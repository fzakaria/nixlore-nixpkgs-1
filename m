From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 25 Mar 2025 11:20:15 +0000
Message-ID: <370444.rc2011879859@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1929709447@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1929709447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2011879859
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -621,6 +621,21 @@ in {
> [...]
> +      runtimeInputs = [
> +        pkgs.coreutils
> +        pkgs.gnugrep
> +        pkgs.syncthing
> +      ];
> +      script = ''
> +        syncthing generate --config "$out"
> +        < "$out"/config.xml grep -oP '(?<=<device id=")[^"]+' | uniq > "$out"/syncthing.pub

```suggestion
        < "$out"/config.xml grep -m 1 -oP '(?<=<device id=")[^"]+' > "$out"/syncthing.pub
```
should guarantee that it can yield no more than 1 id (uniq could still yield multiple, different ids). Due to the regex match not applying to empty strings, grep will already return rc 1 if no id is found, so the `set -e` in the reference backend should fetch it.

Might be a good idea to explicitly define that scripts are supposed to be run with `set -e`. :)
