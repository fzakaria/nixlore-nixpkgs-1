From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Wed, 09 Apr 2025 05:06:37 +0000
Message-ID: <300532.rc2034453475@nixpkgs.nixlore.dev>
In-Reply-To: <300532.patch.5ae4eef56b03@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev> <300532.patch.5ae4eef56b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#discussion_r2034453475
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/crate.toml b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/crate.toml
> @@ -11,3 +11,6 @@ keywords = [
>  [dependencies]
>  foo = { workspace = true, features = ["cat"] }
>  bar = "1.0.0"
> +
> +[lints]
> +workspace = true

Does it make sense to test this both in `gitDependencyWorkspaceInheritance` and the new `workspaceLints` test?
