From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 05:23:04 +0000
Message-ID: <423945.rc2595964457@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595964457
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    hexdump
> +    locale
> +  ];
> +
> +  installCheckTarget = "test";
> +
> +  passthru.updateScript = callPackage ./update.nix { inherit (finalAttrs) pname version; };

```suggestion
  passthru.updateScript = [
    (callPackage ./update.nix { })
    finalAttrs.version
  ];
```
Maybe the current version could be passed as an argument to the script?
