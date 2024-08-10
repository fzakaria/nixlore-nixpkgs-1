From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitrise: init at 2.19.0
Date: Sat, 10 Aug 2024 10:26:19 +0000
Message-ID: <332816.rc1712619547@nixpkgs.nixlore.dev>
In-Reply-To: <332816.rc1712613835@nixpkgs.nixlore.dev>
References: <332816@nixpkgs.nixlore.dev> <332816.rc1712613835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332816#discussion_r1712619547
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bitrise-io";
> +    repo = "bitrise";
> +    rev = version;
> +    hash = "sha256-VjuDeRl/rqA7bdhn9REdxdjRon5WxHkFIveOYNpQqa8=";
> +  };
> +
> +  doCheck = false; # many tests rely on writing to $HOME/.bitrise

I started working around the failing tests, but after patching $HOME, I found out that some tests rely on network access, so this is going be a longer journey
