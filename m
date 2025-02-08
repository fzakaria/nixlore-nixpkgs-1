From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: init at 1.2.6
Date: Sat, 08 Feb 2025 12:19:16 +0000
Message-ID: <380288.rc1947712174@nixpkgs.nixlore.dev>
In-Reply-To: <380288.rc1947650245@nixpkgs.nixlore.dev>
References: <380288@nixpkgs.nixlore.dev> <380288.rc1947650245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380288#discussion_r1947712174
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windsurf/package.nix b/pkgs/by-name/wi/windsurf/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nixosTests,
> +  commandLineArgs ? "",
> +  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
> +}:
> +let
> +  info =
> +    (lib.importJSON ./info.json)."${stdenv.hostPlatform.system}"
> +      or (throw "windsurf: unsupported system ${stdenv.hostPlatform.system}");

If I don't add this, ci may fails, see
```
https://github.com/NixOS/nixpkgs/pull/367650/files#r1897089366
```
