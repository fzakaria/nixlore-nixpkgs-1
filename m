From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pushlog: init at 0.3.1 (pkg+module)
Date: Sun, 13 Jul 2025 22:31:30 +0000
Message-ID: <412677.rc2203556192@nixpkgs.nixlore.dev>
In-Reply-To: <412677.rc2118952746@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev> <412677.rc2118952746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677#discussion_r2203556192
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushlog/package.nix b/pkgs/by-name/pu/pushlog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    click
> +    fuzzywuzzy
> +    levenshtein
> +    pyyaml
> +    setuptools
> +    systemd
> +  ];

That's the one thing I could not get to work, so I went with:
```nix
  nativeBuildInputs = with python3Packages; [
    setuptools
  ];

  dependencies = with python3Packages; [
    click
    fuzzywuzzy
    levenshtein
    pyyaml
    systemd
  ];
```
