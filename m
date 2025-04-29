From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Tue, 29 Apr 2025 14:38:27 +0000
Message-ID: <402598.rc2066722676@nixpkgs.nixlore.dev>
In-Reply-To: <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev> <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598#discussion_r2066722676
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atomic-browser/package.nix b/pkgs/by-name/at/atomic-browser/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  stdenv,
> +  nodejs,
> +  fetchFromGitHub,
> +  pnpm_9,
> +  atomic-server,

This is actually not needed if you're gonna specify the `src` directly, because `atomic-server` was only used before to get common things between it and `atomic-browser`, like `src`.

So we either continue sharing the `version` and `src` with `atomic-server` or we remove this.
