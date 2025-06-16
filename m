From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Mon, 16 Jun 2025 14:23:20 +0000
Message-ID: <417048.rc2150145247@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2150145247
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix b/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchzip {
> +    inherit url hash;
> +    postFetch = ''
> +      # Add missing integrity and resolved fields
> +      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
> +    '';
> +  };
> +  package = (lib.importJSON (src + "/package.json")) // {

Eval Outpaths check seems to be failing because of this IFD. I thought it would be no problem to do this, since `importNpmLock` is doing [the same thing](https://github.com/NixOS/nixpkgs/blob/7d66df760c0d524479a6f946e34963fb055211e0/pkgs/build-support/node/import-npm-lock/default.nix#L81) anyway. Is this really not possible? And why?
