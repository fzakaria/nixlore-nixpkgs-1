From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 12:15:36 +0000
Message-ID: <424987.rc2204751858@nixpkgs.nixlore.dev>
In-Reply-To: <424987.rc2204712967@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev> <424987.rc2204712967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#discussion_r2204751858
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,11 +1,13 @@
> [...]
>    bun,
>    fetchFromGitHub,
>    fetchurl,
> +  installShellCompletions ? stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform,
> +  installShellFiles,
> +  lib,
>    nix-update-script,
> +  stdenvNoCC,

No idea, never paid attention to arg order (i personally prefer putting them in order they are used in the code, but `lib` and the builder go first). Maybe just an unwritten custom
