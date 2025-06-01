From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pushlog: init at 0.3.1 (pkg+module)
Date: Sun, 01 Jun 2025 09:52:19 +0000
Message-ID: <412677.rc2118952746@nixpkgs.nixlore.dev>
In-Reply-To: <412677.patch.919582465b96@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev> <412677.patch.919582465b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677#discussion_r2118952746
X-GitHub-Login: pluiedev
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

Python dependencies use the dependencies key, while build dependencies use build-dependencies

```suggestion
  build-dependencies = with python3Packages; [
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
