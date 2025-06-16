From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Mon, 16 Jun 2025 12:36:23 +0000
Message-ID: <416030.rc2149909018@nixpkgs.nixlore.dev>
In-Reply-To: <416030.rc2149901964@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev> <416030.rc2149901964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#discussion_r2149909018
X-GitHub-Login: Moraxyc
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

It seems that `patchShebangs` doesn't work in this case.

```
➜ head result/etc/bash_completion.d/pinyin_completion.bash
#!/usr/bin/env bash

# Load bash-completion if not loaded
# [ -f /usr/share/bash-completion/bash_completion ] && \
#     . /usr/share/bash-completion/bash_completion

# Detect bash-completion
if ! declare -F _comp_compgen_filedir &>/dev/null; then
    echo "No function _comp_compgen_filedir found. Please install bash-completion first."
    exit 1
```
