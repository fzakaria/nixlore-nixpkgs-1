From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Tue, 06 Feb 2024 16:44:16 +0000
Message-ID: <284706.rc1480218778@nixpkgs.nixlore.dev>
In-Reply-To: <284706.rc1480059391@nixpkgs.nixlore.dev>
References: <284706@nixpkgs.nixlore.dev> <284706.rc1480059391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284706#discussion_r1480218778
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh b/pkgs/os-specific/darwin/apple-sdk-11.0/cf-setup-hook.sh
> @@ -1,6 +1,14 @@
>  forceLinkCoreFoundationFramework() {
> -  NIX_CFLAGS_COMPILE="-F@out@/Library/Frameworks${NIX_CFLAGS_COMPILE:+ }${NIX_CFLAGS_COMPILE-}"

Hm, I'm not sure I follow. Is it safe to assume that `NIX_CFLAGS_COMPILE*` is always set? Because if it's not then this is definitely necessary. Or is the question whether `-F@out@/Library/Frameworks` is necessary in the first place?

Either way, this hook is most likely getting removed in `24.05`, so I wouldn't worry too much about it as long as it's correct.
