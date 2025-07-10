From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopensprinkler: init at 0.7.15, home-assistant-custom-components.hass-opensprinkler: init at 1.5.1
Date: Thu, 10 Jul 2025 17:43:50 +0000
Message-ID: <423969.rc2198325228@nixpkgs.nixlore.dev>
In-Reply-To: <423969.rc2197522775@nixpkgs.nixlore.dev>
References: <423969@nixpkgs.nixlore.dev> <423969.rc2197522775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423969#discussion_r2198325228
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "pyopensprinkler";
> +  version = "0.7.15";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-NiRWZpujClVvnICH9m5xh9meOGALnK76b0gJssRZkRA=";
> +  };

Unfortunately, I believe the pytest tests upstream aren't good candidates for package builds. They're integration tests that run against a docker container. See https://github.com/vinteo/py-opensprinkler/issues/4.

I have made the change to fetch from github, but to get this PR working, I've explicitly set `doCheck = false;` and left a comment explaining that there are no useful tests to run.

Hopefully this is acceptable? I suppose I could add a nixos test that runs these integration tests from pyopensprinkler, but I'm not convinced upstream is even paying attention to those integration tests right now (they're configured to run on travis, and AFAICT, [they were last run 2 years ago](https://github.com/vinteo/py-opensprinkler/issues/4#issuecomment-3058307657))
