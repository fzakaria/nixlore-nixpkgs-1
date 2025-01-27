From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 17:57:41 +0000
Message-ID: <282798.rc1930970391@nixpkgs.nixlore.dev>
In-Reply-To: <282798.rc1930950609@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.rc1930950609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1930970391
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -31,34 +31,36 @@ def replace_key(
>          local_dep = table[key]
>          del local_dep["workspace"]
>  
> -        workspace_dep = workspace_manifest[section][key]
> -
>          if section == "dependencies":

There may be cases where there is no value for a key such as "dependencies".
I encountered this when building the sui package.
