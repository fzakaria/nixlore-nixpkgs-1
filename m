From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samfirm-js: init at 0.3.0-unstable-2023-12-27
Date: Wed, 02 Jul 2025 18:46:05 +0000
Message-ID: <416737.rc2180760033@nixpkgs.nixlore.dev>
In-Reply-To: <416737.patch.e1d7968b15a0@nixpkgs.nixlore.dev>
References: <416737@nixpkgs.nixlore.dev> <416737.patch.e1d7968b15a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416737#discussion_r2180760033
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samfirm-js/package.nix b/pkgs/by-name/sa/samfirm-js/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "samfirm.js";
> +    rev = "5e2537c2452c3033259a1e4399d9bb755e99f1da";
> +    hash = "sha256-81nWdIXJMXy5P37K9A3hAdLrYAEtqPJy7baM1Z22tzs=";
> +  };
> +
> +  npmDepsHash = "sha256-os75tFpyxzxGpt5Era+K+zgMJyfwD4u0AtTRLC/fPUQ=";
> +
> +  installPhase = "install -Dm555 dist/index.js $out/bin/samfirm-js";

Ah yes, forgot to set hooks:
```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 dist/index.js $out/bin/samfirm-js
    runHook postInstall
  '';
```
