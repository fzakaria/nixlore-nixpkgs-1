From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: apply patches for CVE-2022-48174, CVE-2023-42366, CVE-2023-42363, CVE-2023-42364 and CVE-2023-42365
Date: Fri, 16 Aug 2024 18:09:57 +0000
Message-ID: <334899.rc1720157859@nixpkgs.nixlore.dev>
In-Reply-To: <334899.rc1719699325@nixpkgs.nixlore.dev>
References: <334899@nixpkgs.nixlore.dev> <334899.rc1719699325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334899#discussion_r1720157859
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -75,6 +75,26 @@ stdenv.mkDerivation rec {
>        url = "https://git.alpinelinux.org/aports/plain/main/busybox/0002-nslookup-sanitize-all-printed-strings-with-printable.patch?id=ed92963eb55bbc8d938097b9ccb3e221a94653f4";
>        sha256 = "sha256-vl1wPbsHtXY9naajjnTicQ7Uj3N+EQ8pRNnrdsiow+w=";
>      })
> +    (fetchurl {

Used `fetchpatch` for all the new patches since we are pulling it into the derivation anyway.
