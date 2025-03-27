From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.2.0 -> 17.9.1
Date: Thu, 27 Mar 2025 22:24:27 +0000
Message-ID: <392089.rc2017672137@nixpkgs.nixlore.dev>
In-Reply-To: <392089.patch.7dcaf4d07d41@nixpkgs.nixlore.dev>
References: <392089@nixpkgs.nixlore.dev> <392089.patch.7dcaf4d07d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392089#discussion_r2017672137
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -50,13 +55,26 @@ buildGoModule rec {
>      rm executors/docker/services_test.go
>    '';
>  
> +  postPatch = ''
> +    substituteInPlace Makefile --replace-fail "export VERSION := \$(shell ./ci/version)" "export VERSION := ${version}"
> +    substituteInPlace Makefile --replace-fail "REVISION := \$(shell git rev-parse --short=8 HEAD || echo unknown)" "REVISION := v${version}"

Perhaps I am wrong but, I think the `.git` folder is stripped out, so `git rev-parse` won't work.
Have you tested this?
