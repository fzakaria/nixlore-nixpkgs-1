From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varia: fix missing dependencies
Date: Mon, 10 Mar 2025 16:48:02 +0000
Message-ID: <388737.rc1987672414@nixpkgs.nixlore.dev>
In-Reply-To: <388737.rc1987665726@nixpkgs.nixlore.dev>
References: <388737@nixpkgs.nixlore.dev> <388737.rc1987665726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388737#discussion_r1987672414
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
> @@ -27,6 +28,8 @@ python3Packages.buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace src/varia-py.in \
>        --replace-fail 'aria2cexec = sys.argv[1]' 'aria2cexec = "${lib.getExe aria2}"'
> +    substituteInPlace src/varia-py.in \

Yeah I saw that, that's not something wrong and I'd like to get the effective fix quickly.
