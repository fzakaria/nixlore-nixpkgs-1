From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Tue, 15 Apr 2025 18:52:01 +0000
Message-ID: <398799.rc2045259553@nixpkgs.nixlore.dev>
In-Reply-To: <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev> <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#discussion_r2045259553
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-ament-build/package.nix b/pkgs/by-name/ca/cargo-ament-build/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-5D0eB3GCQLgVYuYkHMTkboruiYSAaWy3qZjF/hVpRP0=";
> +  };
> +  cargoLock.lockFile = ./Cargo.lock;
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +  nativeBuildInputs = [ pkg-config ];
> +  passthru.updateScript = nix-update-script { };

ideally these would be spaced out
```suggestion
  version = "0.1.9";
  
  src = fetchFromGitHub {
    owner = "ros2-rust";
    repo = "cargo-ament-build";
    tag = "v${finalAttrs.version}";
    hash = "sha256-5D0eB3GCQLgVYuYkHMTkboruiYSAaWy3qZjF/hVpRP0=";
  };
  
  cargoLock.lockFile = ./Cargo.lock;
  
  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';
  
  nativeBuildInputs = [ pkg-config ];
  
  passthru.updateScript = nix-update-script { };
```
