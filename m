From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 15:35:33 +0000
Message-ID: <398587.rc2347397006@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347397006
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix
> @@ -0,0 +1,61 @@
> [...]
> +{
> +  config = lib.mkIf (cfg.enable && cfg.backend == "firewalld") {
> +    assertions = [
> +      {
> +        assertion = cfg.interfaces == { };
> +        message = ''
> +          Per interface configurations is not supported with the firewalld
> +          based firewall. Create zones with `services.firewalld.zones` instead.

Based on my initial testing, I think this assertion would benefit from printing some info on where `networking.firewall.interfaces` is defined, as that won't be present in the assertion's stack trace.

This is especially true as some of those definitions may come from NixOS rather than from user's modules.

```suggestion
          Per interface configurations is not supported with the firewalld based firewall.
          Create zones with `${options.services.firewalld.zones}` instead.
          Definition values:${lib.options.showDefs opts.interfaces.definitionsWithLocations}}
```

For me personally, this prints:
```
nix-repl> :p lib.options.showDefs options.networking.firewall.interfaces.definitionsWithLocations

- In `/nix/store/cpgm559flcxsidri2071yji92wm3x6vy-source/nixos/modules/virtualisation/podman/default.nix':
    {
      podman0 = {
        allowedUDPPorts = {
          _type = "if";
          condition = true;
    ...
- In `/nix/store/cpgm559flcxsidri2071yji92wm3x6vy-source/nixos/modules/services/networking/netbird.nix': { }
```
```
nix-repl> :p options.networking.firewall.interfaces.definitionsWithLocations
[
  {
    file = "/nix/store/cpgm559flcxsidri2071yji92wm3x6vy-source/nixos/modules/virtualisation/podman/default.nix";
    value = {
      podman0 = {
        allowedUDPPorts = {
          _type = "if";
          condition = true;
          content = [ 53 ];
        };
      };
    };
  }
  {
    file = "/nix/store/cpgm559flcxsidri2071yji92wm3x6vy-source/nixos/modules/services/networking/netbird.nix";
    value = { };
  }
]
```

...If the definitions are likely to be whole modules and/or mkIf wrappers that `showDefs` won't render well, maybe it's better just to print the definitions files instead? EDIT: on the other hand, `showDefs` does at least provide the context of `podman0.allowedUDPPorts`.

`lib.options.showFiles` puts all files on one line, so I'd probably concat-map them instead:
```
nix-repl> :p lib.concatMapStrings (file: "\n- " + file) options.networking.firewall.interfaces.files

- /nix/store/cpgm559flcxsidri2071yji92wm3x6vy-source/nixos/modules/virtualisation/podman/default.nix
- /nix/store/cpgm559flcxsidri2071yji92wm3x6vy-source/nixos/modules/services/networking/netbird.nix
```
