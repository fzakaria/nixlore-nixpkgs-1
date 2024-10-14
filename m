From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.05] percona: update packages, init 8.4
Date: Mon, 14 Oct 2024 13:45:01 +0000
Message-ID: <346437.rc1799541083@nixpkgs.nixlore.dev>
In-Reply-To: <346437.patch.369350afcba8@nixpkgs.nixlore.dev>
References: <346437@nixpkgs.nixlore.dev> <346437.patch.369350afcba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346437#discussion_r1799541083
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
> @@ -14,8 +49,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cmake
> +    pkg-config
> +    makeWrapper
> +    # required for scripts/CMakeLists.txt
> +    coreutils
> +    gnugrep
> +    procps
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];

This is not the diff from before on 24.05, but includes https://github.com/NixOS/nixpkgs/commit/a5dcd41e27c1330eb8333951938511c3a5e97f9c.

I'm fine with including this as well, however please do so as separate commit.
Sorry for the extra work here, but a commit called claiming to reformat files must not have functional changes in it.
