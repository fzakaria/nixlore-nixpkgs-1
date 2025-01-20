From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-nuke: 2.25.0 -> 3.44.0
Date: Mon, 20 Jan 2025 12:45:09 +0000
Message-ID: <374286.rc1922350507@nixpkgs.nixlore.dev>
In-Reply-To: <374286.patch.7b23fdcdd70e@nixpkgs.nixlore.dev>
References: <374286@nixpkgs.nixlore.dev> <374286.patch.7b23fdcdd70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374286#discussion_r1922350507
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-nuke/package.nix b/pkgs/by-name/aw/aws-nuke/package.nix
> @@ -42,12 +42,12 @@ buildGoModule rec {
>        --zsh <($out/bin/aws-nuke completion zsh)
>    '';

Please modify as `postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''`, see #308283
