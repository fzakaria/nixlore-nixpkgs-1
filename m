From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Wed, 04 Jun 2025 00:56:17 +0000
Message-ID: <413480.rc2125211609@nixpkgs.nixlore.dev>
In-Reply-To: <413480.patch.78c34e97c661@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev> <413480.patch.78c34e97c661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#discussion_r2125211609
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    export HOME="$(mktemp -d)"
> +    installShellCompletion --cmd boring      \
> +      --bash <($out/bin/boring --shell bash) \
> +      --fish <($out/bin/boring --shell fish) \
> +      --zsh  <($out/bin/boring --shell zsh)
> +    unset HOME
> +  '';

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd boring      \
      --bash <($out/bin/boring --shell bash) \
      --fish <($out/bin/boring --shell fish) \
      --zsh  <($out/bin/boring --shell zsh)
  '';
```
We could also use `writableTmpDirAsHomeHook` for this purpose, but just removing it works for this package.
