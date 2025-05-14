From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator-mcp: init at 0.20.0
Date: Wed, 14 May 2025 12:55:58 +0000
Message-ID: <406488.rc2088879991@nixpkgs.nixlore.dev>
In-Reply-To: <406488.patch.83fccab40aec@nixpkgs.nixlore.dev>
References: <406488@nixpkgs.nixlore.dev> <406488.patch.83fccab40aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406488#discussion_r2088879991
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    mv $out/bin/mcp $out/bin/flux-operator-mcp
> +    for shell in bash fish zsh; do
> +      installShellCompletion --cmd flux-operator-mcp \
> +        --$shell <($out/bin/flux-operator-mcp completion $shell)
> +    done
> +  '';

```suggestion
  postInstall = ''
    mv $out/bin/mcp $out/bin/flux-operator-mcp
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    for shell in bash fish zsh; do
      installShellCompletion --cmd flux-operator-mcp \
        --$shell <($out/bin/flux-operator-mcp completion $shell)
    done
  '';
```
Apply format yourself
