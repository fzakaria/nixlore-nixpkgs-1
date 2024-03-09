From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-6_0: add patch to fix broken build
Date: Sat, 09 Mar 2024 17:48:24 +0000
Message-ID: <293556.rc1518633198@nixpkgs.nixlore.dev>
In-Reply-To: <293556.rc1515147080@nixpkgs.nixlore.dev>
References: <293556@nixpkgs.nixlore.dev> <293556.rc1515147080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293556#discussion_r1518633198
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/6.0.nix b/pkgs/servers/nosql/mongodb/6.0.nix
> @@ -9,6 +9,7 @@ buildMongoDB {
>    version = "6.0.13";
>    sha256 = "sha256-BD3XrTdv4sCa3h37o1A2s3/R0R8zHiR59a4pY0RxLGU=";
>    patches = [
> +    ./fix-gcc-13-ctype-6_0.patch

You can get an comment in the .nix that explains what the patch is doing. 
But I really dont get the point using an additional fetchpatch with an url to github (where then always an connection to github must be opened) instead of including it locally in the repo like all the other patched.
Reminder that mongo is not free software and has to be build every time instead of downloading it from cache.nixos.org.

This patch affects just the 6.0 version (since this commit https://github.com/NixOS/nixpkgs/commit/f29d66a77f6f5de17158037eef7e52b4f555ce77), hence it is included in the 6.0.nix file.
