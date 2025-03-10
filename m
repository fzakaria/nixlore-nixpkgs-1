From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varia: fix missing dependencies
Date: Mon, 10 Mar 2025 16:46:07 +0000
Message-ID: <388737.rc1987669319@nixpkgs.nixlore.dev>
In-Reply-To: <388737.rc1987665726@nixpkgs.nixlore.dev>
References: <388737@nixpkgs.nixlore.dev> <388737.rc1987665726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388737#discussion_r1987669319
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
> @@ -27,6 +28,8 @@ python3Packages.buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace src/varia-py.in \
>        --replace-fail 'aria2cexec = sys.argv[1]' 'aria2cexec = "${lib.getExe aria2}"'
> +    substituteInPlace src/varia-py.in \

oh ok I'll make another pr to fix that
