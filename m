From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Thu, 01 Jan 2026 19:24:48 +0000
Message-ID: <415364.rc2656564322@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653087172@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653087172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2656564322
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    repo = "pennylane";
> +    tag = "v${version}";
> +    hash = "sha256-in57w19nWUUqVhK63ObQ3HSnphKmcmw8feqh/Aypm7c=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  doCheck = false; # Tests are very time consuming

I recommend packaging `pennylane-lightning` in here *or* disabling that block of tests with a note.

UPDATE: `pennylane` lists `pennylane-lightning` in its requirements, so you'll need to package it in here. Are you having trouble with a circular dependency?
