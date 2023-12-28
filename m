From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: fix desktop icons
Date: Thu, 28 Dec 2023 08:34:36 +0000
Message-ID: <275948.rc1437477059@nixpkgs.nixlore.dev>
In-Reply-To: <275948.patch.920f39c1c0fe@nixpkgs.nixlore.dev>
References: <275948@nixpkgs.nixlore.dev> <275948.patch.920f39c1c0fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275948#discussion_r1437477059
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -31,10 +31,8 @@ python3.pkgs.buildPythonApplication rec {
>        --replace "FOLDER=/etc/legion_linux/" "FOLDER=$out/share/legion_linux"
>      substituteInPlace ./legion_linux/legion.py \
>        --replace "/etc/legion_linux" "$out/share/legion_linux"
> -  '';
> -
> -  postInstall = ''
> -    cp ./legion_linux/legion_logo.png $out/${python3.sitePackages}/legion_logo.png

This might have been needed in a previous version, or maybe I misunderstood something. Which means that I think this removal is good.
