From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manix: 0.7.1 -> 0.8.0
Date: Sun, 28 Jan 2024 16:30:06 +0000
Message-ID: <280617.rc1468898347@nixpkgs.nixlore.dev>
In-Reply-To: <280617.patch.a44c757bb740@nixpkgs.nixlore.dev>
References: <280617@nixpkgs.nixlore.dev> <280617.patch.a44c757bb740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280617#discussion_r1468898347
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manix/package.nix b/pkgs/by-name/ma/manix/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with lib; {
> +    description = "A fast CLI documentation searcher for Nix";
> +    homepage = "https://github.com/nix-community/manix";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ iogamaster lecoqjacob ];
> +    mainProgram = "manix";
> +  };
> +}

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "manix";
  version = "0.8.0";

  src = fetchFromGitHub {
    owner = "nix-community";
    repo = "manix";
    rev = "v${finalAttrs.version}";
    hash = "sha256-b/3NvY+puffiQFCQuhRMe81x2wm3vR01MR3iwe/gJkw=";
  };

  cargoHash = "sha256-4qyFVVIlJXgLnkp+Ln4uMlY0BBl8t1na67rSM2iIoEA=";

  meta = with lib; {
    description = "A fast CLI documentation searcher for Nix";
    homepage = "https://github.com/nix-community/manix";
    license = licenses.mpl20;
    maintainers = with maintainers; [ iogamaster lecoqjacob ];
    mainProgram = "manix";
  };
})
```
