From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-solaredge-exporter: init at 0.1.5
Date: Wed, 02 Apr 2025 01:19:47 +0000
Message-ID: <395123.rc2023872131@nixpkgs.nixlore.dev>
In-Reply-To: <395123.rc2023684391@nixpkgs.nixlore.dev>
References: <395123@nixpkgs.nixlore.dev> <395123.rc2023684391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395123#discussion_r2023872131
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix b/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';
> +  };
> +
> +  # do not use real BuildDate, but fixed imagenary (commit date) for binary reproducibility
> +  preBuild = ''
> +    ldflags+=" -X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)"
> +  '';

Im fine with unix timestamp zero. 
- Less payload for the builder
- Smaller flake means less chance to fail in future

I have seen both variants already exist within the repo and would prefer simpler a flake as well.

I changed my build template from unix ts zero to this solution on explicit request.

My proposal would be: 
Use unix ts zero now.

Switch back (all flakes) to commit date as soon we have commit date support via fetchFromGitHub variable. 

@drupol ?
