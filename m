From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.gluten:_0.3.0_=E2=86=92_0.5.0?=
Date: Tue, 05 Dec 2023 00:18:36 +0000
Message-ID: <271979.rc1414687915@nixpkgs.nixlore.dev>
In-Reply-To: <271979.rc1414683981@nixpkgs.nixlore.dev>
References: <271979@nixpkgs.nixlore.dev> <271979.rc1414683981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271979#discussion_r1414687915
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gluten/eio.nix b/pkgs/development/ocaml-modules/gluten/eio.nix
> @@ -0,0 +1,12 @@
> [...]
> +  inherit (gluten) src version;
> +
> +  propagatedBuildInputs = [ gluten eio ];
> +
> +  meta = gluten.meta // {
> +    description = "EIO runtime for gluten";
> +  };
> +}

Using it in the same sense as:

> The difference between a meta package and a regular package is that a meta package is empty and exists purely to link related packages together via dependencies. A meta package, often (though not always) titled with the "-meta" suffix, provides similar functionality to a package group in that it enables multiple related packages to be installed or uninstalled simultaneously. 

https://wiki.archlinux.org/title/Meta_package_and_package_group

> One of the handy features of apt (the packaging system used by Ubuntu) is the use of metapackages. These packages do not contain actual software, they simply depend on other packages to be installed. This setup allows entire sets of software to be installed by selecting only the appropriate metapackage. For example, an Ubuntu user can install the Kubuntu environment (KDE and all its associated programs) by selecting "kubuntu-desktop." 

https://help.ubuntu.com/community/MetaPackages
