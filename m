From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kolla: init at 18.1.0
Date: Tue, 06 Aug 2024 11:16:02 +0000
Message-ID: <332693.rc1705358741@nixpkgs.nixlore.dev>
In-Reply-To: <332693.patch.d73d70261f6b@nixpkgs.nixlore.dev>
References: <332693@nixpkgs.nixlore.dev> <332693.patch.d73d70261f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332693#discussion_r1705358741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [
> +    pbr
> +    jinja2
> +    oslo-config
> +    gitpython
> +    pythonPackages.docker
> +    pythonPackages.podman
> +  ];

```suggestion

  build-system = with pythonPackages; [
    setuptools
    pbr
  ];

  dependencies = with pythonPackages; [
    jinja2
    oslo-config
    gitpython
    pythonPackages.docker
    pythonPackages.podman
  ];
```

Separate build and runtime dependencies into `build-system` and `dependencies`, which is the PEP517 lingo for `nativeBuildInputs` and `propagatedBuildInputs`.
