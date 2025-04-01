From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sops + age plugin wrapper
Date: Tue, 01 Apr 2025 14:30:05 +0000
Message-ID: <395189.rc2022984374@nixpkgs.nixlore.dev>
In-Reply-To: <395189.patch.5d9c67a8f791@nixpkgs.nixlore.dev>
References: <395189@nixpkgs.nixlore.dev> <395189.patch.5d9c67a8f791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395189#discussion_r2022984374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
> @@ -28,19 +32,34 @@ buildGoModule rec {
> [...]
> -  '';
> +  postInstall =
> +    ''
> +      installShellCompletion --cmd sops --bash ${./bash_autocomplete}
> +      installShellCompletion --cmd sops --zsh ${./zsh_autocomplete}
> +    ''
> +    + (lib.optionalString (ageWithPlugins != null) ''
> +      wrapProgram "$out/bin/sops" \

Should we not rather make this another derivation that does `makeWrapper ${sops}/bin/sops $out/bin/sops ...`? Than we don't have to recompile sops everytime we add plugins.
