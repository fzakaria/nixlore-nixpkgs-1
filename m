From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: Deduplicate docs
Date: Mon, 11 Mar 2024 15:37:14 +0000
Message-ID: <294944.rc1519932181@nixpkgs.nixlore.dev>
In-Reply-To: <294944.rc1519871873@nixpkgs.nixlore.dev>
References: <294944@nixpkgs.nixlore.dev> <294944.rc1519871873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294944#discussion_r1519932181
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -665,8 +623,8 @@ rec {
>        '');
>  
>  
> -  # Write the references (i.e. the runtime dependencies in the Nix store) of `path` to a file.
> -
> +  # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
> +  # See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeReferencesToFile
>    writeReferencesToFile = path: runCommand "runtime-deps"

They can be moved back, and something like nixdoc can be added.
For now what matters is that there's no more duplication and contributors know where to add their docs when they change/add things.
