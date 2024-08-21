From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:17:26 +0000
Message-ID: <328849.rc1724156225@nixpkgs.nixlore.dev>
In-Reply-To: <328849.rc1724149382@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.rc1724149382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724156225
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafill/package.nix b/pkgs/by-name/al/alphafill/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-vXzylvecsYDxmQ2r9W8aQsMYZqzY1mIIQLJHUCDWi9k=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "1.2.4" "" \
> +      --replace-fail "6.0.11" "" \
> +      --replace-fail "QUIET" ""

May you proposed an expression to replace `find_package\((?<name>\w+)\s+(?=\d|[.]+)\s+(?=QUIET)?\)` by `find_package(<name>)`? I have no clue how to do this using `sed`
