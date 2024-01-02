From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.highdicom: init at 0.22.0
Date: Tue, 02 Jan 2024 17:02:05 +0000
Message-ID: <277954.rc1439641972@nixpkgs.nixlore.dev>
In-Reply-To: <277954.rc1439618535@nixpkgs.nixlore.dev>
References: <277954@nixpkgs.nixlore.dev> <277954.rc1439618535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277954#discussion_r1439641972
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpls/default.nix b/pkgs/development/python-modules/pillow-jpls/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    owner = "planetmarshall";
> +    repo = "pillow-jpls";
> +    inherit rev;
> +    hash = "sha256-+cLd04t+gCAy0gxXi5lex368Y6/Vu/fLsu4E8zcG654=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace '"conan~=2.0.16",' ""

Unfortunately pythonRemoveDeps doesn't appear to work (this has largely been my experience with pyproject-based packages, but I haven't really investigated why).
