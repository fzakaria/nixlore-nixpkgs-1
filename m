From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.9.0
Date: Wed, 20 Nov 2024 07:55:53 +0000
Message-ID: <317782.rc1849782441@nixpkgs.nixlore.dev>
In-Reply-To: <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
References: <317782@nixpkgs.nixlore.dev> <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317782#discussion_r1849782441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-tf5FU1k140g84/BxruFXQS2h3kL1hSCvDv9kljPI410=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace ./pyproject.toml \
> +      --replace-fail '"textual[syntax]==0.79.1",' '"textual[syntax]>=0.79.1",'
> +  '';

have you tried `pythonRelaxDeps`?
