From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 18:18:15 +0000
Message-ID: <359718.rc1862574772@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1861604705@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1861604705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1862574772
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embedchain/default.nix b/pkgs/development/python-modules/embedchain/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  inherit version;
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  src = "${repo}/embedchain";

You don't need to download the repo again in here. Import mem0ai as a dependency, then `src = mem0ai.src;` and `sourceRoot = "${src.name}/embedchain";`
