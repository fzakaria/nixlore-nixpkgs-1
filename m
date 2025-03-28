From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] az-pim-cli: init at 1.6.0
Date: Fri, 28 Mar 2025 06:25:36 +0000
Message-ID: <393900.rc2017997139@nixpkgs.nixlore.dev>
In-Reply-To: <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
References: <393900@nixpkgs.nixlore.dev> <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393900#discussion_r2017997139
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "netr0m";
> +    repo = "az-pim-cli";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-Zi/DNTroMews4PvPCeLWSq74xWdZ22NO2VtmW91zcfs=";
> +  };
> +
> +  vendorHash = "sha256-g4NcRNmHXS3mOtE0nbV96vFFoVzGFbAvcj/vkdXshoU=";
> +

```suggestion

  nativeBuildInputs = [
    installShellFiles
  ];

  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
    let
      emulator = stdenv.hostPlatform.emulator buildPackages;
    in
    ''
      installShellCompletion --cmd az-pim-cli \
        --bash <(${emulator} $out/bin/az-pim-cli completion bash) \
        --fish <(${emulator} $out/bin/az-pim-cli completion fish) \
        --zsh <(${emulator} $out/bin/az-pim-cli completion zsh)
    ''
  );
```
This adds shell completions.
