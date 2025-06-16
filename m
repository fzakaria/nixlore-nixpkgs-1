From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Mon, 16 Jun 2025 12:32:21 +0000
Message-ID: <416030.rc2149901964@nixpkgs.nixlore.dev>
In-Reply-To: <416030.patch.d1cbf3d36fd3@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev> <416030.patch.d1cbf3d36fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#discussion_r2149901964
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix b/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  strictDeps = true;
> +
> +  cargoHash = "sha256-SAegFsmn91xrWg0o7lHgk+vRqTQhabev9dP+Lbk/h5s=";
> +
> +  buildInputs = [ bash ];
> +
> +  postInstall = ''
> +    install -Dm644 scripts/bash_pinyin_completion $out/etc/bash_completion.d/pinyin_completion.bash

```suggestion
    substituteInPlace scripts/bash_pinyin_completion \
      --replace-fail 'bash-pinyin-completion-rs' "$out/bin/bash-pinyin-completion-rs"
    patchShebangs scripts/bash_pinyin_completion
    install -Dm644 scripts/bash_pinyin_completion $out/etc/bash_completion.d/pinyin_completion.bash
```
