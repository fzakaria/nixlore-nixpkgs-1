From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simplicial: init at 1.0.1
Date: Mon, 17 Mar 2025 15:23:25 +0000
Message-ID: <390693.rc1999006532@nixpkgs.nixlore.dev>
In-Reply-To: <390693.patch.422d055d7535@nixpkgs.nixlore.dev>
References: <390693@nixpkgs.nixlore.dev> <390693.patch.422d055d7535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390693#discussion_r1999006532
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "simplicial";
> +    rev = "v${version}";
> +    hash = "sha256-o9YoswTthqW+xMrIrSMscRPnqz9A0EGQMXlbuIZ0OWE=";
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

(nit)
The check phase happens after the build, so it might be better to move it after `pythonImportsCheck`
