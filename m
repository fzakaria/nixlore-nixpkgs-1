From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: apply patches for CVE-2022-48174, CVE-2023-42366, CVE-2023-42363, CVE-2023-42364 and CVE-2023-42365
Date: Fri, 16 Aug 2024 19:34:33 +0000
Message-ID: <334899.rc1720271547@nixpkgs.nixlore.dev>
In-Reply-To: <334899.rc1720229549@nixpkgs.nixlore.dev>
References: <334899@nixpkgs.nixlore.dev> <334899.rc1720229549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334899#discussion_r1720271547
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -75,6 +75,26 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      name = "CVE-2022-48174.patch"; # https://bugs.busybox.net/show_bug.cgi?id=15216
> +      url = "https://git.busybox.net/busybox/patch/?id=d417193cf37ca1005830d7e16f5fa7e1d8a44209";
> +      hash = "sha256-mpDEwYncpU6X6tmtj9xM2KCrB/v2ys5bYxmPPrhm6es=";
> +    })
> +    (fetchpatch {
> +      name = "CVE-2023-42366.patch"; # https://bugs.busybox.net/show_bug.cgi?id=15874
> +      url = "https://bugs.busybox.net/attachment.cgi?id=9697";

Yes, Alpine does: https://git.alpinelinux.org/aports/tree/main/busybox/0037-awk.c-fix-CVE-2023-42366-bug-15874.patch


The patch is pretty minimal and seems coherent to me.
