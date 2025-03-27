From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.2.0 -> 17.9.1
Date: Thu, 27 Mar 2025 23:04:15 +0000
Message-ID: <392089.rc2017700962@nixpkgs.nixlore.dev>
In-Reply-To: <392089.rc2017672137@nixpkgs.nixlore.dev>
References: <392089@nixpkgs.nixlore.dev> <392089.rc2017672137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392089#discussion_r2017700962
X-GitHub-Login: leona-ya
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

That's correct. I switched back to draft, as I made a mistake while pushing. 17.9.2 introduced further changes (mroe tests fail when not there is no .git directory). I'm currently trying some more things...
