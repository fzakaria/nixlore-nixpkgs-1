From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Fri, 01 Mar 2024 08:15:39 +0000
Message-ID: <292115.rc1508636940@nixpkgs.nixlore.dev>
In-Reply-To: <292115.rc1508559750@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev> <292115.rc1508559750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#discussion_r1508636940
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -4,6 +4,42 @@ let
> [...]
> +    to your extra config, you would unset `wireplumber.script-engine`.
> +    If you don't want to accidentally unset sub-attributes in the same top-level
> +    attribute like this, then be sure to copy the defaults for the top-level
> +    attribute (in this case `context.properties`).
> +  '';
> +  mkConfigFileFromDefault = name: extraConfig:
> +    {
> +      "share/wireplumber/${name}.conf" = pkgs.writeText name (

Asahi audio also adds a file to `wireplumber.conf.d` to configure realtime settings, I somehow missed that. I guess they too assume `conf.d` merging works. I have tried your exact test with a `dropin.conf` in `wireplumber.conf.d` with the following contents:
```
context.properties = {
  log.level = 4
}
```
After a `systemctl --user daemon-reload` and a restart of `wireplumber.service` the log level has not changed though. That's what I meant. Perhaps you see some issue with how I'm testing this.
For reference: I've tested this with the state before this PR, so I can test without a `wireplumber.conf` being added to `/etc/wireplumber`
