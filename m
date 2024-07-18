From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scram_2, scram_3: init
Date: Thu, 18 Jul 2024 20:57:15 +0000
Message-ID: <267306.rc1683495436@nixpkgs.nixlore.dev>
In-Reply-To: <267306.patch.5ce3308e6c25@nixpkgs.nixlore.dev>
References: <267306@nixpkgs.nixlore.dev> <267306.patch.5ce3308e6c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267306#discussion_r1683495436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scram/default.nix b/pkgs/development/python-modules/scram/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +    # Reference "SCRAMV3"
> +    rev = "49a36349e8482b5953e79b49352b80eb234c50e6";
> +    hash = "sha256-rYFh11kLhVOzgLKYJXPHBf6bgsQqL7DB1ISsFWAJbPI=";
> +  };
> +
> +  postPatch = ''
> +    # Ignore the specified version for the test_require packages
> +    sed -E -i "s/^([ ]*')(pytest|mock|flake8)==[a-z0-9\\.\\-]+(',)\$/\\1\\2\\3/" setup.py

We can safely ignore all version constraints when we run tests
