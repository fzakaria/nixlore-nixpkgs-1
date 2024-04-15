From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaka-packager: 2.6.1 -> 3.2.0
Date: Mon, 15 Apr 2024 21:16:11 +0000
Message-ID: <301846.rc1566448871@nixpkgs.nixlore.dev>
In-Reply-To: <301846.rc1566287028@nixpkgs.nixlore.dev>
References: <301846@nixpkgs.nixlore.dev> <301846.rc1566287028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301846#discussion_r1566448871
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

This will take some time and quite a bit of patching CMakeLists unfortunately, as upstream shaka-packager is set up to produce a mostly static binary (besides glibc).
