From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 1.0.0 -> unstable-2023.11.18
Date: Mon, 20 Nov 2023 06:03:37 +0000
Message-ID: <268443.rc1398695895@nixpkgs.nixlore.dev>
In-Reply-To: <268443.rc1398691897@nixpkgs.nixlore.dev>
References: <268443@nixpkgs.nixlore.dev> <268443.rc1398691897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268443#discussion_r1398695895
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -33,7 +41,8 @@ stdenv.mkDerivation rec {
>      install -Dt $out/bin/ gpu-screen-recorder-gtk
>      install -Dt $out/share/applications/ gpu-screen-recorder-gtk.desktop
>  
> -    wrapProgram $out/bin/gpu-screen-recorder-gtk --prefix PATH : ${lib.makeBinPath [ gpu-screen-recorder ]}
> +    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ gpu-screen-recorder ]})
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}:/run/opengl-driver/lib)

added
