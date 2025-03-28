From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Fri, 28 Mar 2025 14:28:06 +0000
Message-ID: <386645.rc2018788401@nixpkgs.nixlore.dev>
In-Reply-To: <386645.rc2017670931@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.rc2017670931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2018788401
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min-ed-launcher/package.nix b/pkgs/by-name/mi/min-ed-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    leaveDotGit = true;
> +  };
> +
> +  projectFile = "MinEdLauncher.sln";
> +  nugetDeps = ./deps.json;
> +  buildInputs = [
> +    git

well, including git as a build input and leaving the .git folder increases the closure size substantially.
