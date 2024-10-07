From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Mon, 07 Oct 2024 10:45:48 +0000
Message-ID: <339874.rc1789978226@nixpkgs.nixlore.dev>
In-Reply-To: <339874.rc1789080326@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.rc1789080326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1789978226
X-GitHub-Login: 4evy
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

I'm not exactly sure how that would be implemented..
