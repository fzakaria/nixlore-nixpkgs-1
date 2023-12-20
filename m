From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Wed, 20 Dec 2023 17:29:17 +0000
Message-ID: <274862.rc1432996929@nixpkgs.nixlore.dev>
In-Reply-To: <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev> <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#discussion_r1432996929
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "ffpyplayer";
> +  version = "4.5.1";
> +  src = fetchFromGitHub {
> +    owner = "matham";
> +    repo = pname;
> +    rev = "v${version}";

When fetching a tag from Git, use `refs/tags/${version}` instead of `${version}`.
