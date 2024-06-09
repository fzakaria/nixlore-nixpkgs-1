From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=5F7zz:_24.05_=E2=86=92_24.06?=
Date: Sun, 09 Jun 2024 18:50:26 +0000
Message-ID: <318506.rc1632370142@nixpkgs.nixlore.dev>
In-Reply-To: <318506.rc1632354579@nixpkgs.nixlore.dev>
References: <318506@nixpkgs.nixlore.dev> <318506.rc1632354579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318506#discussion_r1632370142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -117,6 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
>        package = finalAttrs.finalPackage;
>        command = "7zz --help";
>      };
> +    # used by update script
> +    unfree = _7zz.override { enableUnfree = true; };

Resolved by including an older commit of mine that exposes the value in top-level.
