From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bwbasic: darwin build fix, derivation cleanup / RFC format
Date: Mon, 02 Sep 2024 04:14:23 +0000
Message-ID: <336730.rc1740304066@nixpkgs.nixlore.dev>
In-Reply-To: <336730.patch.5e0698df32f1@nixpkgs.nixlore.dev>
References: <336730@nixpkgs.nixlore.dev> <336730.patch.5e0698df32f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336730#discussion_r1740304066
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
> @@ -1,15 +1,24 @@
> [...]
> +}:
> +
> +gccStdenv.mkDerivation {
>    pname = "bwbasic";
>    version = "3.20";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/project/bwbasic/bwbasic/version%203.20/bwbasic-3.20.zip";

```suggestion
    url = "mirror://sourceforge/project/bwbasic/bwbasic/version%20${finalAttrs.version}/bwbasic-${finalAttrs.version}.zip";
```
