From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Mon, 01 Jan 2024 14:39:42 +0000
Message-ID: <275614.rc1439039274@nixpkgs.nixlore.dev>
In-Reply-To: <275614.rc1439038510@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev> <275614.rc1439038510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#discussion_r1439039274
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2691,19 +2691,25 @@ self: super: {
> [...]
> +      src = pkgs.fetchFromGitHub {
> +        owner = "PostgREST";
> +        repo = "postgrest";
> +        rev = "v${version}";
> +        hash = "sha256-fpGeL8R6hziEtIgHUMfWLF7JAjo3FDYQw3xPSeQH+to=";
> +      };
> +    })
> +    (self.generateOptparseApplicativeCompletions [ "postgrest" ])

To clarify: I meant only this exact one line, because the completions are a permanent override.
