From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] i3: fix and reenable the testsuite
Date: Mon, 11 Mar 2024 22:10:13 +0000
Message-ID: <294809.rc1520486679@nixpkgs.nixlore.dev>
In-Reply-To: <294809.patch.081b609aeaa1@nixpkgs.nixlore.dev>
References: <294809@nixpkgs.nixlore.dev> <294809.patch.081b609aeaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294809#discussion_r1520486679
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -29,27 +29,41 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags = [ "--disable-builddir" ];
>  
>    postPatch = ''
>      patchShebangs .
> +
> +    # This testcase generates a Perl executable file with a shebang, and
> +    # patchShebangs can't replace a shebang in the middle of a file.
> +    if [ -f testcases/t/318-i3-dmenu-desktop.t ]; then

Do we need to check if the test case exists?
