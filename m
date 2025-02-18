From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow-plow: init at 0.1.0
Date: Tue, 18 Feb 2025 18:12:58 +0000
Message-ID: <368273.rc1960269931@nixpkgs.nixlore.dev>
In-Reply-To: <368273.patch.41ba76ce7834@nixpkgs.nixlore.dev>
References: <368273@nixpkgs.nixlore.dev> <368273.patch.41ba76ce7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368273#discussion_r1960269931
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snow-plow/package.nix b/pkgs/by-name/sn/snow-plow/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --fish $out/artifacts/snow-plow.fish \
> +      --zsh $out/artifacts/_snow-plow
> +
> +    rm -r $out/artifacts
> +  '';
> +
> +  cargoHash = "sha256-y8o3rn6+0Q/mDfi31sPYGynp4kMF5yFAWYp6vQgQEJc=";
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = [ "--version" ];

```

Just a suggestion: we can add `versionCheckHook` for a simple check.
