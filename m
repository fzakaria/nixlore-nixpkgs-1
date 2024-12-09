From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Mon, 09 Dec 2024 23:09:35 +0000
Message-ID: <363469.rc1876889523@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.74631977d9e9@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.74631977d9e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1876889523
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-e64f8zG+/kV4BmG76UZAhDJL6IeDMbdXwyHgjYiSJtU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
  ]
  ++ lib.optionals stdenv.hostPlatform.isUnix [
    pkg-config
    validatePkgConfig
  ];
```

We can use ninja here to speed up builds a bit, and use `validatePkgConfig` as a quick smoke test for the files being generated
