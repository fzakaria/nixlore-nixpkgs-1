From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Thu, 10 Apr 2025 02:07:03 +0000
Message-ID: <396518.rc2036381146@nixpkgs.nixlore.dev>
In-Reply-To: <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2036381146
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "--push-state"
> +    "--no-as-needed"
> +    "-lEGL"
> +    "-lvulkan"
> +    "-lwayland-client"
> +    "-lxkbcommon"
> +    "--pop-state"
> +  ];

```suggestion
  NIX_LDFLAGS =
    lib.optionals stdenv.isLinux [
      "--push-state"
      "--no-as-needed"
      "-lEGL"
      "-lvulkan"
      "-lwayland-client"
      "-lxkbcommon"
      "--pop-state"
    ]
    ++ lib.optionals stdenv.isDarwin [
      "-lEGL"
      "-lvulkan"
      "-lwayland-client"
      "-lxkbcommon"
    ];
```
