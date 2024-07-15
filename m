From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Mon, 15 Jul 2024 02:55:57 +0000
Message-ID: <326677.rc1677273708@nixpkgs.nixlore.dev>
In-Reply-To: <326677.rc1677222515@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev> <326677.rc1677222515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1677273708
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freej2me/package.nix b/pkgs/by-name/fr/freej2me/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    install -D ${script}/bin/freej2me -t $out/bin
> +    substituteInPlace $out/bin/freej2me \
> +      --replace-fail "@out@" "${placeholder "out"}"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

see the `meta.mainProgram` guidelines here: https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
