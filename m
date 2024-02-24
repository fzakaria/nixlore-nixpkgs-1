From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 16:09:57 +0000
Message-ID: <291129.rc1501608548@nixpkgs.nixlore.dev>
In-Reply-To: <291129.rc1501559645@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev> <291129.rc1501559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#discussion_r1501608548
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  version = "1.1.2837";
> +
> +  src = fetchFromGitHub {
> +    owner = "nesbox";
> +    repo = "TIC-80";
> +    rev = "v" + version;
> +    sha256 = "sha256-2hSaLWw57F19tSfgJvBgbqW52vCu8p/TmoybYzQEybE=";
> +    fetchSubmodules = true;

It also make me a bit sad. [aseprite](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/aseprite/default.nix) is another program with lost of vendored dependencies, but it also offers to use the shared libraries from the environment via CMake options like `-DUSE_SHARED_ZLIB=ON`. I'd like that for TIC-80, as well, but it'd be work to include it upstream.

So I'd propose to do it as a multistep process, where we solve it like this for now, and then go ahead and bring a more flexible build process to TIC-80.
