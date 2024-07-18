From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: install fish,bash,zsh shell completions, added version test
Date: Thu, 18 Jul 2024 13:59:40 +0000
Message-ID: <327994.rc1682897939@nixpkgs.nixlore.dev>
In-Reply-To: <327994.rc1681770974@nixpkgs.nixlore.dev>
References: <327994@nixpkgs.nixlore.dev> <327994.rc1681770974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327994#discussion_r1682897939
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -97,6 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      substituteInPlace $out/libexec/bcachefsck_all \
>        --replace-fail "/usr/bin/python3" "${python3}/bin/python3"
> +

Now the substituteInPlace is also not executed for cross builds, I was thinking more along the lines of
```
postInstall = ''
    substituteInPlace $out/libexec/bcachefsck_all \
      --replace-fail "/usr/bin/python3" "${python3}/bin/python3"
'' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd bcachefs \
      --bash <($out/sbin/bcachefs completions bash) \
      --zsh  <($out/sbin/bcachefs completions zsh) \
      --fish <($out/sbin/bcachefs completions fish)
'';
```
I've tested the build with `nix build .#bcachefs-tools` and `nix build .#pkgsCross.aarch64-multiplatform.bcachefs-tools` (from `x86_64-linux`).
