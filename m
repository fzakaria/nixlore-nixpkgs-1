From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaka-packager: 2.6.1 -> 3.2.0
Date: Fri, 30 Aug 2024 21:02:56 +0000
Message-ID: <301846.rc1739410899@nixpkgs.nixlore.dev>
In-Reply-To: <301846.rc1566287028@nixpkgs.nixlore.dev>
References: <301846@nixpkgs.nixlore.dev> <301846.rc1566287028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301846#discussion_r1739410899
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -1,62 +1,59 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "shaka-project";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-SR5sFcpSbhk1W/epeXMnLfEc/pypuNAieDCzZk4DhEY=";
> +    # dependencies are vendored as git submodules
> +    fetchSubmodules = true;

It took me much more time than anticipated, and I ended up running into a wall back then, but today I spent almost the whole day to give it another shot and finally managed to unvendor all dependencies.
