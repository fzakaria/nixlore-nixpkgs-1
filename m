From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome-feeds: 0.16.2 -> 2.2.0; syndication-domination: init at 1.0-unstable-2023-03-25
Date: Thu, 20 Jun 2024 08:17:30 +0000
Message-ID: <320801.rc1647169112@nixpkgs.nixlore.dev>
In-Reply-To: <320801.patch.b918680e7b5f@nixpkgs.nixlore.dev>
References: <320801@nixpkgs.nixlore.dev> <320801.patch.b918680e7b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320801#discussion_r1647169112
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syndication-domination/package.nix b/pkgs/by-name/sy/syndication-domination/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    python3Packages.python
> +    python3Packages.pybind11
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonBool "TO_JSON_BINARY" true)
> +  ] ++ lib.optionals (!enablePython) [
> +    (lib.mesonBool "PYTHON_BINDINGS" false)

```suggestion
    (lib.mesonBool "PYTHON_BINDINGS" enablePython)
```

Does this work?
