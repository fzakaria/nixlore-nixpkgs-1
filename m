From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32, python3Packages.wxpython: update to libsoup_3
Date: Mon, 14 Apr 2025 10:37:34 +0000
Message-ID: <398405.rc2041879355@nixpkgs.nixlore.dev>
In-Reply-To: <398405.patch.17ddcf7c4535@nixpkgs.nixlore.dev>
References: <398405@nixpkgs.nixlore.dev> <398405.patch.17ddcf7c4535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398405#discussion_r2041879355
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -43,19 +43,28 @@
> [...]
> +        src = fetchFromGitHub {
> +          owner = "prusa3d";
> +          repo = "wxWidgets";
> +          rev = "78aa2dc0ea7ce99dc19adc1140f74c3e2e3f3a26";
> +          hash = "sha256-rYvmNmvv48JSKVT4ph9AS+JdstnLSRmcpWz1IdgBzQo=";
> +          fetchSubmodules = true;
> +        };
> +      });

Always sad to see an override like this in Nixpkgs.  Fedora is able to package it with their normal wxGTK-devel package and webkitgtk 4.1.  Can we learn from what they're doing? https://src.fedoraproject.org/rpms/prusa-slicer/blob/rawhide/f/prusa-slicer.spec#_95
