From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph: init at 0.1.9 python3Packages.langgraph-sdk: init at 0.1.26 langgraph-cli: init at 0.1.49
Date: Fri, 19 Jul 2024 23:25:40 +0000
Message-ID: <328540.rc1685124774@nixpkgs.nixlore.dev>
In-Reply-To: <328540.patch.04683d1b477c@nixpkgs.nixlore.dev>
References: <328540@nixpkgs.nixlore.dev> <328540.patch.04683d1b477c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328540#discussion_r1685124774
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "cli==(.*)"
> +    ];
> +  };
> +
> +  meta = with lib; {

I think you can easily remove `with lib;` and also add `meta.mainProgram`.
