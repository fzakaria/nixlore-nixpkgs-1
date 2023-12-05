From: "UARTman" <UARTman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Tue, 05 Dec 2023 03:35:04 +0000
Message-ID: <272092.rc1414831622@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1414473507@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1414473507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1414831622
X-GitHub-Login: UARTman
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

`gtkclipblock` is a meson project with a git submodule to `funchook-helper` in its `subprojects` folder (`subprojects/funchook-helper`). `funchook-helper` is another meson project (hosted in a different repo) with a git submodule to `funchook` in *its* `subprojects` folder (`subprojects/funchook`). `funchook` is a CMake project that uses FetchContent to get `distorm` (the fourth git repo involved), hence the patch that redirects it to a fetchFromGitHub (because FetchContent can't fetch it when sandboxed).
