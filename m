From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Thu, 03 Jul 2025 07:21:53 +0000
Message-ID: <419020.rc2182050620@nixpkgs.nixlore.dev>
In-Reply-To: <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2182050620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "oklch-color-picker";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-tPYxcZghGR1YZl1bwoDDIBmbTVGuksCpfgLYwG+k4Ws=";
> +  };
> +
> +  cargoHash = "sha256-tdIkvBYKfcbCYXhDbIwXNNbNb4X32uBwDh3mAyqt/IM=";
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];

This fails on darwin, because darwin doesn't use ELF.

You could do this:

```suggestion
  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
```

But the question would remain whether that would cause problems on the darwin build.

Why did you have to use `autoPatchelfHook` / what exactly needs to be fixed here?
