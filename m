From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yambar: disable blanket -Werror, fix `gcc-13` build
Date: Sun, 07 Jan 2024 12:32:40 +0000
Message-ID: <279343.rc1443997004@nixpkgs.nixlore.dev>
In-Reply-To: <279343.patch.4e4a025818e7@nixpkgs.nixlore.dev>
References: <279343@nixpkgs.nixlore.dev> <279343.patch.4e4a025818e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279343#discussion_r1443997004
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yambar/default.nix b/pkgs/applications/misc/yambar/default.nix
> @@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonBuildType = "release";
>  
>    mesonFlags = [
> +    "-Dwerror=false"

```suggestion
    (lib.mesonBool "werror" false)
```
