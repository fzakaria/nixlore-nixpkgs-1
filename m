From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:22:15 +0000
Message-ID: <262347.rc1367964378@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367964378
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,233 @@
> [...]
> +        "lxcfs.service"
> +      ] ++ (lib.optional cfg.socketActivation "incus.socket");
> +      requires = [
> +        "network-online.target"
> +        "lxcfs.service"
> +      ] ++ (lib.optional cfg.socketActivation "incus.socket");
> +
> +      path = lib.optional config.boot.zfs.enabled config.boot.zfs.package;

Semantically speaking, it's not like we're planning to set these to the empty string if the predicates are false, it's more like we don't want to set them at all.

```suggestion
      wantedBy = lib.mkIf (!cfg.socketActivation) "multi-user.target";
      after = [
        "network-online.target"
        "lxcfs.service"
      ] ++ (lib.optional cfg.socketActivation "incus.socket");
      requires = [
        "network-online.target"
        "lxcfs.service"
      ] ++ (lib.optional cfg.socketActivation "incus.socket");

      path = lib.mkIf config.boot.zfs.enabled config.boot.zfs.package;
```
