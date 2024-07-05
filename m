From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debase: init at 2
Date: Fri, 05 Jul 2024 22:08:12 +0000
Message-ID: <318702.rc1667184199@nixpkgs.nixlore.dev>
In-Reply-To: <318702.rc1666929233@nixpkgs.nixlore.dev>
References: <318702@nixpkgs.nixlore.dev> <318702.rc1666929233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318702#discussion_r1667184199
X-GitHub-Login: jeremyschlatter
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

I didn't know that. Thanks. We only needed it for the commit hash, so instead I'm just including the hash as a literal string: https://github.com/NixOS/nixpkgs/pull/318702/files#diff-319911f9c744f0ad71f957f7d339493a2843a178e11cf7a45f18e4af5f57bb0aR37

I wanted to get the hash programmatically, but I don't know a way to do it in the sandbox without `leaveDotGit`. I suppose it's easy enough to update it manually. I added comments reminding future editors to do so.
