From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 18 Sep 2024 12:46:43 +0000
Message-ID: <331313.rc1764992346@nixpkgs.nixlore.dev>
In-Reply-To: <331313.rc1764616667@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.rc1764616667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1764992346
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r *.app $out/Applications
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

I used `mkdir` and `cp` because I was unable to use `install` to recursively copy files. Sadly, the suggested code fails to compile for me for the exact same reason.
