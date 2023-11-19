From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 1.0.0 -> unstable-2023.11.18
Date: Sun, 19 Nov 2023 16:41:01 +0000
Message-ID: <268443.rc1398444726@nixpkgs.nixlore.dev>
In-Reply-To: <268443.rc1398361214@nixpkgs.nixlore.dev>
References: <268443@nixpkgs.nixlore.dev> <268443.rc1398361214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268443#discussion_r1398444726
X-GitHub-Login: dec05eba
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
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]})

Oh I see what the issue is. gpu-screen-recorder in the default.nix file refers to a very old commit (d6cf3b73549f48bb1a640e6359fc45ee776b7188) while the gtk gui refers to the latest commit. The gpu screen recorder cli should also refer to the latest commit. But that should be fixed if you use the tar files mentioned in the other comment. In general the gtk gui and the gpu screen recorder command line tool should be code from the same date.
