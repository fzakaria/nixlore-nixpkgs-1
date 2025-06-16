From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Mon, 16 Jun 2025 11:20:02 +0000
Message-ID: <416030.rc2149701169@nixpkgs.nixlore.dev>
In-Reply-To: <416030.rc2149395636@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev> <416030.rc2149395636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#discussion_r2149701169
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix b/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-h4l4plGMn5WMhU60+m60Uf45UfPNDb0X+E2LK3U3jxw=";
> +  };
> +
> +  cargoHash = "sha256-SAegFsmn91xrWg0o7lHgk+vRqTQhabev9dP+Lbk/h5s=";
> +
> +  postInstall = ''
> +    install -Dm644 scripts/bash_pinyin_completion $out/etc/bash_completion.d/pinyin_completion.bash

> Don't know if `installShellFiles` would be better here.

The file is installed into `$out/etc/bash_completion.d/` because the script is not specific to a single command. IIRC, files in `$out/share/bash-completion/completions/` are lazily loaded — they’re only sourced when the corresponding command is invoked. In our case, we need the script to be [loaded globally during the shell startup phase](https://github.com/NixOS/nixpkgs/blob/da2bef2f491e4b763ab297e0269ab3fe496fd9a5/nixos/modules/programs/bash/bash-completion.nix#L40-L42).

---

> Also the file contains a shebang, which could be a problem for cross compilation, if not substituted correctly.

So should I substitute the shebang with `${pkgs.bash}/bin/bash`?
