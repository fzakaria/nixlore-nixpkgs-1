From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Mon, 16 Jun 2025 02:54:32 +0000
Message-ID: <416090.rc2148960255@nixpkgs.nixlore.dev>
In-Reply-To: <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2148960255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  vendorHash = "sha256-0E/9fONanSxb2Tv5wKIpf1J/A6Hdge23xy3r6pFyV9E=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

```suggestion

  nativeBuildInputs = [ installShellFiles ];

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd s \
      --bash <($out/bin/s completion bash) \
      --fish <($out/bin/s completion fish) \
      --zsh <($out/bin/s completion zsh)
  '';

```
https://github.com/zquestz/s/blob/7259a0cf06c719e72a3dbd29f01c9428d4a503a7/cmd/search.go#L64
