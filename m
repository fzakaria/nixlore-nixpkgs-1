From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Mon, 14 Apr 2025 08:09:54 +0000
Message-ID: <397213.rc2041632062@nixpkgs.nixlore.dev>
In-Reply-To: <397213.rc2041114219@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev> <397213.rc2041114219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#discussion_r2041632062
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "macpm";
> +  version = "2024-11-19";

Just a heads-up that there are guidelines for unstable versioning, so here should be `0.24-unstable-2024-11-19`. https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
