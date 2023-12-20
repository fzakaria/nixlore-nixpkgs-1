From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: apply patch for CVE-2023-48795
Date: Wed, 20 Dec 2023 21:07:44 +0000
Message-ID: <275641.rc1433185181@nixpkgs.nixlore.dev>
In-Reply-To: <275641.patch.1bfeb1412bfc@nixpkgs.nixlore.dev>
References: <275641@nixpkgs.nixlore.dev> <275641.patch.1bfeb1412bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275641#discussion_r1433185181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libssh2/default.nix b/pkgs/development/libraries/libssh2/default.nix
> @@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-NzYWHkHiaTMk3rOMJs/cPv5iCdY0ukJY2xzs/2pa1GE=";
>    };
>  
> +  patches = [
> +    # fetchpatch cannot be used due to infinite recursion

```suggestion
    # fetchpatch cannot be used due to infinite recursion
    # https://github.com/libssh2/libssh2/commit/d34d9258b8420b19ec3f97b4cc5bf7aa7d98e35a
```
