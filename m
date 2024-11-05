From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidekick: init at 0.6.6
Date: Tue, 05 Nov 2024 21:31:54 +0000
Message-ID: <353505.rc1830029208@nixpkgs.nixlore.dev>
In-Reply-To: <353505.rc1829546857@nixpkgs.nixlore.dev>
References: <353505@nixpkgs.nixlore.dev> <353505.rc1829546857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353505#discussion_r1830029208
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sidekick/package.nix b/pkgs/by-name/si/sidekick/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    installShellCompletion --cmd sidekick \
> +      --bash <($out/bin/sidekick completion bash) \
> +      --fish <($out/bin/sidekick completion fish) \
> +      --zsh <($out/bin/sidekick completion zsh)
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

~~just wondering, but buildGoModule doesn't run install checks afaik, and there's no Makefile either, is this really necessary?~~

Nevermind this. I just connected the part that was marked to the comment. Good catch.
