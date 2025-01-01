From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Wed, 01 Jan 2025 03:07:49 +0000
Message-ID: <369574.rc1900312886@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc1900131002@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc1900131002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1900312886
X-GitHub-Login: Atemu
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

fetchgit is the closest to the actual source.

As we've learned in April, a tarball can contain anything Jia Tan wants it to and it's quite a lot easier to hide stuff in a rando tarball download vs. a git history.

fetchzip unpacks a given archive and thereby abstracts away any oddities in how it's packaged up which you had to work around here.
