From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Tue, 06 Feb 2024 15:43:07 +0000
Message-ID: <284706.rc1480059391@nixpkgs.nixlore.dev>
In-Reply-To: <284706.patch.1d8c2f118c35@nixpkgs.nixlore.dev>
References: <284706@nixpkgs.nixlore.dev> <284706.patch.1d8c2f118c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284706#discussion_r1480059391
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh b/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh
> @@ -1,6 +1,14 @@
>  forceLinkCoreFoundationFramework() {
> -  NIX_CFLAGS_COMPILE="-F@out@/Library/Frameworks${NIX_CFLAGS_COMPILE:+ }${NIX_CFLAGS_COMPILE-}"

Do we actually want to include `-F@out@/Library/Frameworks` if `NIX_CFLAGS_COMPILE` (suffixed or not) is unset or empty?

It's valid if we just want to maintain this behavior unchanged but I do wonder whether it makes sense.
