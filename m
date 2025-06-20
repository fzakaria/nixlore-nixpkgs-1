From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Fri, 20 Jun 2025 12:09:10 +0000
Message-ID: <417959.rc2158812468@nixpkgs.nixlore.dev>
In-Reply-To: <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2158812468
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    in
> +    ''
> +      installShellCompletion --cmd foxglove \
> +        --bash <(${emulator} $out/bin/foxglove completion bash) \
> +        --fish <(${emulator} $out/bin/foxglove completion fish) \
> +        --zsh <(${emulator} $out/bin/foxglove completion zsh)
> +    ''
> +  );

question (non-blocking): Should we use emulator here?
```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd foxglove \
      --bash <("$out/bin/foxglove" completion bash) \
      --fish <("$out/bin/foxglove" completion fish) \
      --zsh <("$out/bin/foxglove" completion zsh)
  '';
```
