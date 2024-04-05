From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 05 Apr 2024 16:30:57 +0000
Message-ID: <282912.rc1553975986@nixpkgs.nixlore.dev>
In-Reply-To: <282912.patch.08746b5cf79c@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev> <282912.patch.08746b5cf79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#discussion_r1553975986
X-GitHub-Login: SuperSandro2000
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

setup.py test is deprecated. Since this is just unittest, we can probably execute them with pytest without problems
