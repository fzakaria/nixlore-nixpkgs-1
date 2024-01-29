From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:40:22 +0000
Message-ID: <277661.rc1470111422@nixpkgs.nixlore.dev>
In-Reply-To: <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470111422
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hhd-dev";
> +    repo = "hhd";
> +    rev = "abe34c6841476f5b41afe30ee18ff3e510402d68";
> +    hash = "sha256-ovLC1BQ98jUaDEMPBzWma4TYSzTF+yE/cMemFdJmqlE=";
> +  };
> +
> +  pythonPath = with python3.pkgs; [

Don't use both `pythonPath` and `propagatedBuildInputs`; these roughly mean the same thing. Use only `propagatedBuildInputs`.
