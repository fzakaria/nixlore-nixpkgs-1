From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sops + age plugin wrapper
Date: Tue, 01 Apr 2025 14:34:51 +0000
Message-ID: <395189.rc2022993391@nixpkgs.nixlore.dev>
In-Reply-To: <395189.patch.5d9c67a8f791@nixpkgs.nixlore.dev>
References: <395189@nixpkgs.nixlore.dev> <395189.patch.5d9c67a8f791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395189#discussion_r2022993391
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
> @@ -28,19 +32,34 @@ buildGoModule rec {
> [...]
> +  postInstall =
> +    ''
> +      installShellCompletion --cmd sops --bash ${./bash_autocomplete}
> +      installShellCompletion --cmd sops --zsh ${./zsh_autocomplete}
> +    ''
> +    + (lib.optionalString (ageWithPlugins != null) ''
> +      wrapProgram "$out/bin/sops" \
> +          --prefix PATH : "${lib.makeBinPath [ ageWithPlugins ]}"

Are you sure this is correct? Afaik sops links against the age library and own't pick up this. We rather need the plugins in here. sops need them in PATH instead same way as age.
