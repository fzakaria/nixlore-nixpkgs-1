From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 14:18:53 +0000
Message-ID: <393260.rc2016782354@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2016510586@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2016510586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2016782354
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -36,18 +52,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      stripRoot = false;
>    };
>  
> -  npmDepsHash = "sha256-PLX/mN7xu8gMh2BkkyTncP3+rJ3nBmX+pHxl0ONXbe4=";
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +

Testing it locally gives the following output:
```text
../flake ❄ ❯ nix build .#copilot-language-server-fhs -L
copilot-language-server-fhs> structuredAttrs is enabled

../flake ❄ ❯ ./result/bin/copilot-language-server-fhs-1.292.0 --version
1.292.0

../flake ❄ ❯ ll result/bin/
lrwxrwxrwx root root 85 B 1970-01-01 01:00:01 --  copilot-language-server-fhs-1.292.0 ⇒ /nix/store/cph6wdhrvamq5niwc4ckz8rc0s15k73y-copilot-language-server-fhs-1.292.0-bwrap
```

Am I understanding something wrong here?
