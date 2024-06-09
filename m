From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: add upstream patch to fix FreeBSD build
Date: Sun, 09 Jun 2024 09:51:15 +0000
Message-ID: <318178.rc1632222899@nixpkgs.nixlore.dev>
In-Reply-To: <318178.patch.f92e6e80b5db@nixpkgs.nixlore.dev>
References: <318178@nixpkgs.nixlore.dev> <318178.patch.f92e6e80b5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318178#discussion_r1632222899
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
> @@ -38,10 +38,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-mDt5wy570qrUc0clGa3GhZFTKgL0sfnQcWJEJBKAbKs=";
> -  })];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/tmux/tmux/commit/2d1afa0e62a24aa7c53ce4fb6f1e35e29d01a904.diff";
> +      hash = "sha256-mDt5wy570qrUc0clGa3GhZFTKgL0sfnQcWJEJBKAbKs=";
> +    })
> +    (fetchpatch {

while first patch didn't have any comment, is it possible to add comment to this patch ? something like fix for android but also fixes build for FreeBSD ?
