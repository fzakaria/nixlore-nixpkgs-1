From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-jump: init at 0.3.1
Date: Sun, 01 Jun 2025 14:35:04 +0000
Message-ID: <411231.rc2119214850@nixpkgs.nixlore.dev>
In-Reply-To: <411231.patch.f0bef342fb99@nixpkgs.nixlore.dev>
References: <411231@nixpkgs.nixlore.dev> <411231.patch.f0bef342fb99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411231#discussion_r2119214850
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-jump/package.nix b/pkgs/by-name/gi/git-jump/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    installManPage git-jump.1
> +  '';
> +
> +  preFixup = ''
> +    rm $out/lib/node_modules/git-jump/node_modules/.bin/{tsc,tsserver}
> +  '';
> +
> +  doInstallCheck = true;

Did you want to add `versionCheckHook`?

It doesn't run anything if you don't specify hooks.
