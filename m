From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Fri, 17 May 2024 23:13:58 +0000
Message-ID: <311789.rc1605607856@nixpkgs.nixlore.dev>
In-Reply-To: <311789.rc1601171293@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev> <311789.rc1601171293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#discussion_r1605607856
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17006,6 +17008,7 @@ with pkgs;
>      nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
>      nativePrefix = stdenv.cc.nativePrefix or "";
>      noLibc = !self.nativeLibc && (self.libc == null);
> +    propagateDoc = if self.nativeTools then false else ((stdenv.cc ? man) && (cc ? man));

I added it in an attempt to fix a totally different problem and then forgot to remove it. It's gone now.
