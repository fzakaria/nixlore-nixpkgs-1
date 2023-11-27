From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 13.0.0 -> 14.0.1
Date: Mon, 27 Nov 2023 00:01:16 +0000
Message-ID: <270281.rc1405513918@nixpkgs.nixlore.dev>
In-Reply-To: <270281.patch.9c04c7fda57f@nixpkgs.nixlore.dev>
References: <270281@nixpkgs.nixlore.dev> <270281.patch.9c04c7fda57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270281#discussion_r1405513918
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -11,29 +10,32 @@
> [...]
> +    installManPage rg.1
> 
> -    installShellCompletion $releaseDir/build/ripgrep-*/out/rg.{bash,fish}
> -    installShellCompletion --zsh complete/_rg
> +    installShellCompletion --cmd rg \
> +      --bash <($out/bin/rg --generate complete-bash) \
> +      --fish <($out/bin/rg --generate complete-fish) \
> +      --zsh <($out/bin/rg --generate complete-zsh)

Sweet, saw this in the release notes.
