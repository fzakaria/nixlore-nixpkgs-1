From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: pull upstream fix for libxml2-2.12 build failure
Date: Tue, 02 Jan 2024 12:53:05 +0000
Message-ID: <278026.rc1439423145@nixpkgs.nixlore.dev>
In-Reply-To: <278026.patch.d519ac780d25@nixpkgs.nixlore.dev>
References: <278026@nixpkgs.nixlore.dev> <278026.patch.d519ac780d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278026#discussion_r1439423145
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/liferea/default.nix b/pkgs/applications/networking/newsreaders/liferea/default.nix
> @@ -31,6 +32,16 @@ stdenv.mkDerivation rec {
>      hash = "sha256-twczHU41xXJvBg4nTQyJrmNCCSoJWAnRLs4DV0uKpjE=";
>    };
>  
> +  patches = [
> +    # Pull upstream fix for libxml2-2.12 compatibility:
> +    #   https://github.com/lwindolf/liferea/pull/1329
> +    (fetchpatch {
> +      name = "libfml2-2.12.patch";

```suggestion
      name = "libxml2-2.12.patch";
```
