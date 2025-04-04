From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: init at 0.19.0
Date: Fri, 04 Apr 2025 16:10:16 +0000
Message-ID: <396063.rc2029094293@nixpkgs.nixlore.dev>
In-Reply-To: <396063.patch.a44e3553f776@nixpkgs.nixlore.dev>
References: <396063@nixpkgs.nixlore.dev> <396063.patch.a44e3553f776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396063#discussion_r2029094293
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    runHook preBuild
> +    ./build.sh
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -m555 -D bin/bashunit $out/bin/bashunit

@emaryn  I read [here](https://discourse.nixos.org/t/set-permissions-on-file-linked-with-xdg-configfile/26683) that nix store files are either 555 or 444. So 555 or 755 should both result in having 555 permission in the store and that is why I have it set explicitly.

But maybe 755 is clearer. When I grep through nixpkgs I see both 555 and 755. Do you know what is preferred? I am open for both :smiley:.
