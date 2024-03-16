From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: fix build for latest jdk
Date: Sat, 16 Mar 2024 16:21:11 +0000
Message-ID: <296392.rc1527196372@nixpkgs.nixlore.dev>
In-Reply-To: <296392.rc1527167068@nixpkgs.nixlore.dev>
References: <296392@nixpkgs.nixlore.dev> <296392.rc1527167068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296392#discussion_r1527196372
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -53,6 +53,9 @@ let
>      nativeBuildInputs = [ makeWrapper unzip autoPatchelfHook ];
>      buildInputs = [ ant jdk p7zip gtk3 gsettings-desktop-schemas libXxf86vm ];
>  
> +    # upstream targets Java 7 by default
> +    env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";

Targeting a later version will require actual patching to the buildfile, because it uses a feature that was removed after java8. It could be done, but I just wanted to fix the build.
