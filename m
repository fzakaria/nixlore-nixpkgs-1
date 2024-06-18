From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Tue, 18 Jun 2024 19:22:37 +0000
Message-ID: <319818.rc1644941560@nixpkgs.nixlore.dev>
In-Reply-To: <319818.rc1644322450@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.rc1644322450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1644941560
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  npmDepsHash = "sha256-VQXljlIHAE2o10cXQlsyhTvBSp3/ycQOJydQGNMiWuk=";
> +
> +  dontNpmBuild = true;
> +
> +  postInstall = ''
> +    mkdir -p $out/share/{bash-completion/completions,zsh/site-functions}
> +    $out/bin/clever --bash-autocomplete-script $out/bin/clever > $out/share/bash-completion/completions/clever

Fixed, thanks I did not know about this one and it is indeed a lot better this way :+1: 

Seems like I've picked up formatting issues when rebasing, don't really know why but I'll check tomorrow to fix CI checks.
