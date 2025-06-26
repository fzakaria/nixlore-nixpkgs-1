From: "RajwolChapagain" <RajwolChapagain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.google-adk: init at 1.4.2
Date: Thu, 26 Jun 2025 13:23:53 +0000
Message-ID: <419611.rc2169067746@nixpkgs.nixlore.dev>
In-Reply-To: <419611.rc2165928058@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev> <419611.rc2165928058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611#discussion_r2169067746
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [
> +    # project.toml lists requests 2.32.4 as required.

Hey. I'm having to circumvent duplicates in closure using ugly hacks because google-adk's other dependencies like google-api-core and google-api-python-client depend on the older version of requests. The cleanest way forward still seems to be to relax the dependency. Should I look for other alternatives? Or can we move forward with the relaxed requests dependency?
