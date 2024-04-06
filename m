From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Sat, 06 Apr 2024 13:26:26 +0000
Message-ID: <282912.rc1554586450@nixpkgs.nixlore.dev>
In-Reply-To: <282912.rc1553975986@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev> <282912.rc1553975986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#discussion_r1554586450
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oncalendar/default.nix b/pkgs/development/python-modules/oncalendar/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "cuu508";
> +    repo = "oncalendar";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-eQYxOnL4/TJbY/nijcPl8TqK2MrwcdISKGfZQoI7828=";
> +  };
> +
> +  checkPhase = ''
> +    ${python.interpreter} setup.py test

It's used by upstream and as even eggs are still supported by most python tooling I'd be okay with taking the risk of having to change it in an update as a maintainer ;D 

But anyways, uses pytestCheckHook now. The unittest one would need extra flags, so I kept it simple.

Hope we can get this merged before the 4th minor release during this PRs lifetime :)
