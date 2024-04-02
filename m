From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-notify: init at 0-unstable-2024-03-19
Date: Tue, 02 Apr 2024 02:03:48 +0000
Message-ID: <299557.rc1547050522@nixpkgs.nixlore.dev>
In-Reply-To: <299557.patch.1a1bfe085781@nixpkgs.nixlore.dev>
References: <299557@nixpkgs.nixlore.dev> <299557.patch.1a1bfe085781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299557#discussion_r1547050522
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-notify/package.nix b/pkgs/by-name/gh/gh-notify/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "meiji163";
> +    repo = "gh-notify";
> +    rev = "0d8fa377d79cfef0f66d2f03a5921a5e598e6807";
> +    hash = "sha256-Ao6gUtgW7enVlWBQhlQDc8ZW/gP90atc2F4rDNUnjj8=";
> +  };
> +
> +  propagatedBuildInputs = [

The final script should be wrapped in `lib.makeBinPath` these packages, not adding to `propagatedBuildInputs`
