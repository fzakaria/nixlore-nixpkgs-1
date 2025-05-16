From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zint: split library and GUI
Date: Fri, 16 May 2025 20:45:22 +0000
Message-ID: <407308.rc2093658162@nixpkgs.nixlore.dev>
In-Reply-To: <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
References: <407308@nixpkgs.nixlore.dev> <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407308#discussion_r2093658162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zint-qt/package.nix b/pkgs/by-name/zi/zint-qt/package.nix
> @@ -8,6 +8,7 @@
>    qt6,
>    versionCheckHook,
>    zlib,
> +  withGUI ? true,
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "zint";

```suggestion
  pname = "zint${lib.optionals withGUI "-qt"}";
```
