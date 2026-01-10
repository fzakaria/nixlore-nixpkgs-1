From: "neko-kai" <neko-kai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keymapper: init module
Date: Sat, 10 Jan 2026 17:59:09 +0000
Message-ID: <328921.rc2678861174@nixpkgs.nixlore.dev>
In-Reply-To: <328921.patch.39f03953fc16@nixpkgs.nixlore.dev>
References: <328921@nixpkgs.nixlore.dev> <328921.patch.39f03953fc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328921#discussion_r2678861174
X-GitHub-Login: neko-kai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keymapper.nix b/nixos/modules/services/hardware/keymapper.nix
> @@ -0,0 +1,267 @@
> [...]
> +        let
> +          contextBody = pipe (removeAttrs context [ "stage" ]) [
> +            (mapAttrsToList (
> +              n: v:
> +              if hasPrefix "no" n && v != null then
> +                ''${removePrefix "no" n}!="${v}"''
> +              else if v != null then
> +                ''${n}="${v}"''

@spitulax Auto-quoting here prevents usage of regexes in config, as in:
```
[title = /Visual Studio Code|Code OSS/i]
```
