From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Sun, 31 Dec 2023 14:09:36 +0000
Message-ID: <276376.rc1438889472@nixpkgs.nixlore.dev>
In-Reply-To: <276376.patch.34d44e4c8fe4@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.patch.34d44e4c8fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1438889472
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacsclient-commands/package.nix b/pkgs/by-name/em/emacsclient-commands/package.nix
> @@ -0,0 +1,28 @@
> +{ pkgs, lib, stdenv, fetchFromGitHub, buildGoModule, runCommandLocal }:

while changing the formatting you can also remove
```suggestion
{ lib, fetchFromGitHub, buildGoModule }:
```
since they are unused. And we should avoid adding pkgs to the scope of this package and instead hook in the buildInputs like gnumake directly.
