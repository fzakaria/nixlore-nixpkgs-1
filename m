From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debase: init at 2
Date: Fri, 05 Jul 2024 15:23:40 +0000
Message-ID: <318702.rc1666929233@nixpkgs.nixlore.dev>
In-Reply-To: <318702@nixpkgs.nixlore.dev>
References: <318702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318702#discussion_r1666929233
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/debase/default.nix b/pkgs/applications/version-management/debase/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src =
> +    (fetchFromGitHub {
> +      owner = "toasterllc";
> +      repo = "debase";
> +      rev = "refs/tags/v${version}";
> +      hash = "sha256-FIWGJtjmLpvxHxDbmbL55FKNkRaBvcPsdWimGWdPfmU=";
> +      fetchSubmodules = true;
> +      leaveDotGit = true;

Can we avoid this? `leaveDotGit` can be unreproducible. If there are just some commands to get version, hash, etc we can substitute them.
