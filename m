From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Tue, 31 Dec 2024 15:48:20 +0000
Message-ID: <369574.rc1900172352@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc1900131002@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc1900131002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1900172352
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-notification.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-notification.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://dec05eba.com/snapshot/${pname}.git.${version}.tar.gz";
> +    hash = "sha256-cyM3y1MYZNEHKyiyAqYXcSwZe0tcnPNukxErm/dIo6Y=";
> +  };
> +
> +  sourceRoot = ".";

`stdenv` expects the `src` to have a single directory after extracting if you don't set `sourceRoot`. But this tarball isn't like that, it has the source files directly in root
