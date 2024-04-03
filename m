From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdadm: Fix hardcoded directory
Date: Wed, 03 Apr 2024 05:21:48 +0000
Message-ID: <301081.rc1548928155@nixpkgs.nixlore.dev>
In-Reply-To: <301081.rc1548888280@nixpkgs.nixlore.dev>
References: <301081@nixpkgs.nixlore.dev> <301081.rc1548888280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301081#discussion_r1548928155
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -9,7 +9,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-QWcnrh8QgOpuMJDOo23QdoJvw2kVHjarc2VXupIZb58=";
>    };
>  
> -  patches = [ ./no-self-references.patch ];
> +  patches = [
> +    ./no-self-references.patch

We can't know _yet_ whether upstream will accept this change or a similar one.
