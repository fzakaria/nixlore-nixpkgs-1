From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 04 Sep 2024 02:34:42 +0000
Message-ID: <339384.rc1742908447@nixpkgs.nixlore.dev>
In-Reply-To: <339384.patch.4cc4fd6ff1b9@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev> <339384.patch.4cc4fd6ff1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#discussion_r1742908447
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -173,6 +181,10 @@ in buildNpmPackage rec {
>        --set-default ELECTRON_IS_DEV 0 \
>        --inherit-argv0
>  
> +    # The polkit policy file should be kept up to date with the one bitwarden-desktop source code; see
> +    # https://github.com/bitwarden/clients/blob/76021b48171b5471a4872cb9d9404c50fbc2fe05/apps/desktop/src/platform/main/biometric/biometric.unix.main.ts#L12-L27
> +    install -Dm644 ${./com.bitwarden.Bitwarden.policy} $out/share/polkit-1/actions/com.bitwarden.Bitwarden.policy

Thoughts: we can probably extract the content and filename directly from original typescript file, e.g. `ts-node -e "import './biometric.unix.main.ts'; console.log(polkitPolicy);"`
