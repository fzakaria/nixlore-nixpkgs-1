From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-jump: init at 0.3.1
Date: Sun, 01 Jun 2025 14:45:25 +0000
Message-ID: <411231.rc2119222249@nixpkgs.nixlore.dev>
In-Reply-To: <411231.rc2119214850@nixpkgs.nixlore.dev>
References: <411231@nixpkgs.nixlore.dev> <411231.rc2119214850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411231#discussion_r2119222249
X-GitHub-Login: JuliusFreudenberger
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

I wanted to, but the program does error out when not run from within a git repository. Even just for the version check.
Somehow I forgot to remove this as well.
