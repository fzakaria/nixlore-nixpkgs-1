From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-uml: init at 0.5.1
Date: Sun, 02 Jun 2024 21:41:00 +0000
Message-ID: <304749.rc1623657233@nixpkgs.nixlore.dev>
In-Reply-To: <304749.patch.69deec439c0a@nixpkgs.nixlore.dev>
References: <304749@nixpkgs.nixlore.dev> <304749.patch.69deec439c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304749#discussion_r1623657233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DGIT_VERSION=${finalAttrs.version}"
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --bash $src/packaging/autocomplete/clang-uml
> +    installShellCompletion --zsh $src/packaging/autocomplete/_clang-uml

```suggestion
    installShellCompletion --cmd clang-uml \
      --bash $src/packaging/autocomplete/clang-uml \
      --zsh $src/packaging/autocomplete/_clang-uml
```
