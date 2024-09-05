From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Thu, 05 Sep 2024 07:18:33 +0000
Message-ID: <339057.rc1744933840@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1743401346@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1743401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1744933840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

For normal packages yes, go is backwards compatible, but packages that deeply go into the compile process like linters may compile but sometimes don't properly work and need a fix because some internal changed.

Also if we need to wait for a few days and updates to some packages, the point of a buildGoModule_latest twingles.
