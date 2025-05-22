From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-pexec: init at 0.4.1
Date: Thu, 22 May 2025 11:39:03 +0000
Message-ID: <409708.rc2102348190@nixpkgs.nixlore.dev>
In-Reply-To: <409708.rc2102285929@nixpkgs.nixlore.dev>
References: <409708@nixpkgs.nixlore.dev> <409708.rc2102285929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409708#discussion_r2102348190
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-pexec/package.nix b/pkgs/by-name/ku/kubectl-pexec/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "kubectl-pexec";

As you can see at the ldfalgs it's compiled in kubectl plugin mode. With the name `kubectl-pexec` it can be executed as a subcommand of kubectl instead of the standalone command. The kubectl subcommand is more convinient than the standalone command.

Edit: The upstream project offers both variants within the releases, the kubectl-pexec binary gets installed if somebody is using the plugin manager krew.
