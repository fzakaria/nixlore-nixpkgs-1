From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 06 Oct 2024 13:10:02 +0000
Message-ID: <339874.rc1789080326@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.04a6068c182c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.04a6068c182c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1789080326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -50,23 +51,30 @@ stdenv.mkDerivation {
> [...]
> +      gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
> +        inherit wrapperDir;
> +      };
> +    in
> +    ''
> +      gappsWrapperArgs+=(--prefix PATH : ${wrapperDir})
> +      gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gpu-screen-recorder-wrapped ]})
> +      gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${

We cannot use patchelf?
