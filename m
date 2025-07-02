From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Wed, 02 Jul 2025 20:05:16 +0000
Message-ID: <419020.rc2180878924@nixpkgs.nixlore.dev>
In-Reply-To: <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2180878924
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  runtimeDependencies = [
> +    pkgs.wayland
> +    pkgs.libxkbcommon
> +    pkgs.libGL
> +  ];

That's an anti-pattern, we don't use `pkgs`. Please add each of them as argument and then:

```suggestion
  runtimeDependencies = [
    wayland
    libxkbcommon
    libGL
  ];
```

That's because `callPackage`, which.. "calls this package" allows some nice things when the arguments are specified explicitly. For example, overriding of each of them etc.
