From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csend: init at 0.1.1
Date: Sun, 08 Jun 2025 16:40:29 +0000
Message-ID: <407578.rc2134764394@nixpkgs.nixlore.dev>
In-Reply-To: <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
References: <407578@nixpkgs.nixlore.dev> <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407578#discussion_r2134764394
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csend/package.nix b/pkgs/by-name/cs/csend/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-v0vTdbMquB4xC/8bJ8nlSaRoxUGb0LWiPD344z7ljYA=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mv build/posix/csend_posix $out/bin

you can use `install -Dm` here instead
