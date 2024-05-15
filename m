From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Wed, 15 May 2024 08:18:22 +0000
Message-ID: <311789.rc1601171293@nixpkgs.nixlore.dev>
In-Reply-To: <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev> <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#discussion_r1601171293
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17006,6 +17008,7 @@ with pkgs;
>      nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
>      nativePrefix = stdenv.cc.nativePrefix or "";
>      noLibc = !self.nativeLibc && (self.libc == null);
> +    propagateDoc = if self.nativeTools then false else ((stdenv.cc ? man) && (cc ? man));

Why set this here instead of modifying the default?
