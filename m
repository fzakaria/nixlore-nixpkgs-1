From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 15:25:48 +0000
Message-ID: <383645.rc1963795860@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963795860
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,199 +1,37 @@
> [...]
> +    with lib;
> +    k: v:
> +    if isString v then
> +      "--${k}=\"${v}\""
> +    else if isList v && all isString v then
> +      concatMapStringsSep " " (v: "--${k}=\"${v}\"") v
> +    else
> +      throw "Ghostty settings value must be string or list of strings: ${v}";

```suggestion
  toGhosttyCommandLine = lib.cli.toGNUCommandLine { optionValueSeparator = "="; };
  configFlags = toGhosttyCommandLine settings;
```
