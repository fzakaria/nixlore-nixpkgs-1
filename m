From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 19:48:32 +0000
Message-ID: <345171.rc1779744606@nixpkgs.nixlore.dev>
In-Reply-To: <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779744606
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17550,6 +17550,10 @@ self: super: with self; {
>      inherit (pkgs) graphviz;
>    };
>  
> +  xen = toPythonModule (pkgs.xen-slim.override {

Using xen-slim causes duplication of xen package in system closure, but xen can't be built with internal qemu on latest python.

I haven't found a good way to only build python package out of xen source tree, but it might be made better in future with dedicated python output.
