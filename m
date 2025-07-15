From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Tue, 15 Jul 2025 07:15:53 +0000
Message-ID: <423177.rc2206616912@nixpkgs.nixlore.dev>
In-Reply-To: <423177.rc2204519345@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.rc2204519345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2206616912
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir --parents $out/bin/
> +      cp gogh.sh $out/bin/${finalAttrs.meta.mainProgram}
> +      cp *.py $out/bin/
> +      cp apply-colors.sh $out/bin/
> +      cp -r installs themes $out/bin/

Is the conventional way to put them in `$out/lib/`?
