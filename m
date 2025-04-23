From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueviewer: add missing deps
Date: Wed, 23 Apr 2025 06:22:50 +0000
Message-ID: <400202.rc2055330899@nixpkgs.nixlore.dev>
In-Reply-To: <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev> <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202#discussion_r2055330899
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueviewer/package.nix b/pkgs/by-name/ue/ueviewer/package.nix
> @@ -4,9 +4,11 @@
>    fetchFromGitHub,
>    fetchpatch,
>    unstableGitUpdater,
> +  libGLU,

Does this really need `libGLU` specifically, instead of just `libGL`? The latter seems to provide `GL/gl.h` and `GL/glext.h` just fine. Or does SDL2 require that?

Just making sure we're not needlessly giving too many `buildInputs`.
