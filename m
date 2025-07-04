From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: Fix MinGW Build
Date: Fri, 04 Jul 2025 03:47:02 +0000
Message-ID: <421397.rc2184260050@nixpkgs.nixlore.dev>
In-Reply-To: <421397.patch.fcecbfc9bf9c@nixpkgs.nixlore.dev>
References: <421397@nixpkgs.nixlore.dev> <421397.patch.fcecbfc9bf9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421397#discussion_r2184260050
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
> @@ -84,6 +84,8 @@ stdenv.mkDerivation {
>      chmod +x $out/bin/egrep $out/bin/fgrep
>    '';
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isMinGW "-Wno-error=format-security";

```suggestion
  env = lib.optionalAttrs stdenv.hostPlatform.isMinGW { NIX_CFLAGS_COMPILE = "-Wno-error=format-security"; };
```

If you want to avoid going into staging. Otherwise please target staging.
