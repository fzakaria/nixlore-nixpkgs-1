From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 06 Jun 2024 00:55:58 +0000
Message-ID: <316975.rc1628600522@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1626603821@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1626603821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1628600522
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    rev = "v${wivrnVersion}";
> +    hash = "sha256-RVRbL9hqy9pMKjvzwaP+9HGEfdpAhmlnnvqZsEGxlCw=";
> +  };
> +
> +  monadoVersion = builtins.head (builtins.elemAt (builtins.split
> +    "monado\n +GIT_TAG +([A-Za-z0-9]+)"
> +    (builtins.readFile (wivrnSrc + "/CMakeLists.txt"))
> +  ) 1);

Yeah I like that approach much better
