From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 13 Apr 2025 05:59:48 +0000
Message-ID: <385145.rc2040949912@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.859d7ce878e6@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.859d7ce878e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r2040949912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cp -v src/images/icon-lilac.svg assets/identifier/static/icon-lilac.svg
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    cp -r assets $out

Use `install -Dt`
