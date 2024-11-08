From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Fri, 08 Nov 2024 10:16:06 +0000
Message-ID: <353783.rc1834081620@nixpkgs.nixlore.dev>
In-Reply-To: <353783.rc1830230225@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev> <353783.rc1830230225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1834081620
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # Upstream composer.json file is missing the name, description and license fields
> +  composerStrictValidation = false;
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME=$(mktemp -d)
> +    yarn config --offline set yarn-offline-mirror $offlineCache

Thank you @lelgenio this worked :+1:
