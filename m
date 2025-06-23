From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Mon, 23 Jun 2025 08:31:45 +0000
Message-ID: <419020.rc2161029702@nixpkgs.nixlore.dev>
In-Reply-To: <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2161029702
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --add-rpath ${
> +        lib.makeLibraryPath [
> +          pkgs.wayland
> +          pkgs.libxkbcommon
> +          pkgs.libGL
> +        ]
> +      }
> +  '';

```suggestion
  nativeBuildInputs = [ autoPatchelfHook ];

  runtimeDependencies = [
    pkgs.wayland
    pkgs.libxkbcommon
    pkgs.libGL
  ];
```
