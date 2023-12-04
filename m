From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Mon, 04 Dec 2023 20:46:15 +0000
Message-ID: <272092.rc1414473507@nixpkgs.nixlore.dev>
In-Reply-To: <272092@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1414473507
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkclipblock/default.nix b/pkgs/tools/misc/gtkclipblock/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "gtkclipblock";
> +  version = "0.2.2";
> +  src = source;
> +  nativeBuildInputs = [ meson cmake ninja pkg-config ];
> +  buildInputs = [ gtk2 gtk3 gtk4 ];
> +  postPatch = ''
> +    substituteInPlace subprojects/funchook-helper/subprojects/funchook/CMakeLists.txt \
> +      --replace "GIT_REPOSITORY https://github.com/gdabah/distorm.git" "SOURCE_DIR ${distorm-src}"

A subproject that gits a subproject that gits a subproject.

How can such a chain work?
