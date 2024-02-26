From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libvpl:_patch_to_search_`/run/opengl-drivers/li?= =?utf-8?q?b/`_for_runtime_implem=E2=80=A6?=
Date: Mon, 26 Feb 2024 14:06:53 +0000
Message-ID: <291559.rc1502669683@nixpkgs.nixlore.dev>
In-Reply-To: <291559.patch.e320f9245df0@nixpkgs.nixlore.dev>
References: <291559@nixpkgs.nixlore.dev> <291559.patch.e320f9245df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291559#discussion_r1502669683
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvpl/opengl-driver-lib.patch b/pkgs/by-name/li/libvpl/opengl-driver-lib.patch
> @@ -0,0 +1,19 @@
> [...]
> ++++ b/libvpl/src/mfx_dispatcher_vpl_loader.cpp
> +@@ -548,6 +548,16 @@ mfxStatus LoaderCtxVPL::BuildListOfCandidateLibs() {
> +         it++;
> +     }
> +
> ++    // fourth priority: /run/opengl-driver/lib/
> ++    searchDirList.clear();
> ++    searchDirList.push_back("/run/opengl-driver/lib/");

`@driverLink@` and `substituteAll { src = ...; inherit (addDriverRunpath) driverLink; }`
