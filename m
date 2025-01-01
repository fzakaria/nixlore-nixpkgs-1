From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Wed, 01 Jan 2025 02:32:18 +0000
Message-ID: <369574.rc1900310198@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc1900131002@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc1900131002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1900310198
X-GitHub-Login: dec05eba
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

src taraball is preferred as its faster on the slow server and increases the load less. But in this case where it does a shallow clone and clone is only done by the ones you mentioned then fetchgit is ok, if it provides a benefit. The git link is primarly intended for development, not distribution, so it's discouraged unless there is a reason to use it.
