From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Sat, 18 Jan 2025 23:52:27 +0000
Message-ID: <369988.rc1921283466@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919184881@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919184881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1921283466
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0020-Use-STL-containers-instead-of-LLVM-containers.patch b/pkgs/by-name/ld/ld64/patches/0020-Use-STL-containers-instead-of-LLVM-containers.patch
> @@ -0,0 +1,2813 @@
> +From 0b4c0b560c83884ec893a63395bc37fde9e4e1da Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Wed, 13 Nov 2024 13:53:14 -0500
> +Subject: [PATCH 20/20] Use STL containers instead of LLVM containers

Yeah, deleting the files on the branch is fine. But if you just do it in a follow‐up commit, then we can omit it from Nixpkgs without any specific patch munging, since it provides no value to us. (If you’re worried about an increasing number of commits to omit, then it should be simple to, say, tag the relevant commits and filter out those patches (if in the commit subject, this would be a simple filename‐based operation).)

(I’d also be fine just, like, pointing the derivation at your repository, which would obviate all these patch size concerns. But if we’re going to vendor this in Nixpkgs I think it’s reasonable to prioritize not having the patches be unnecessarily huge.)
