From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Sun, 25 May 2025 16:54:20 +0000
Message-ID: <408333.rc2106253597@nixpkgs.nixlore.dev>
In-Reply-To: <408333.rc2106147780@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev> <408333.rc2106147780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#discussion_r2106253597
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -65,6 +77,22 @@ stdenv.mkDerivation rec {
> [...]
> +        }", RTLD_NOW)'
> +
> +    # The username will an uninitialized variable and fails the test when auto-allocate-uids.
> +    substituteInPlace tests/m_rootgnutar/mkgnutar.pl \
> +      --replace-fail \
> +        'my $username = $ENV{LOGNAME} || $ENV{USER} || getpwuid($<);' \
> +        'my $username = "root";'
> +  '';

Probably, these are minor changes. I will need to locate the `.so`/`.dylib` a different way without nix, though. I will try to submit these changes upstream, let's see.
