From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clean up cross bootstrapping, take 2
Date: Wed, 04 Sep 2024 19:32:21 +0000
Message-ID: <321525.rc1744314716@nixpkgs.nixlore.dev>
In-Reply-To: <321525.patch.5f134ec6cf66@nixpkgs.nixlore.dev>
References: <321525@nixpkgs.nixlore.dev> <321525.patch.5f134ec6cf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321525#discussion_r1744314716
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -10,15 +10,15 @@
>  , stdenvNoCC
>  , runtimeShell
>  , bintools ? null, libc ? null, coreutils ? null, gnugrep ? null
> -, netbsd ? null, netbsdCross ? null

Technically the removal of these function arguments are breaking changes for out-of-tree code. I think it doesn't matter at all for the cross-compilation use-case, and especially not for core stdenv packages such as these.
