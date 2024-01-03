From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add speakeasy-cli package
Date: Wed, 03 Jan 2024 16:18:37 +0000
Message-ID: <278467.rc1440640241@nixpkgs.nixlore.dev>
In-Reply-To: <278467.patch.f5b137adf452@nixpkgs.nixlore.dev>
References: <278467@nixpkgs.nixlore.dev> <278467.patch.f5b137adf452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278467#discussion_r1440640241
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall;
> +
> +      mkdir -p "$out/bin";
> +
> +      chmod a+x ./out/speakeasy;
> +      cp -r ./out/* "$out";
> +      mv "$out/speakeasy" "$out/bin/"

Shouldn't this be handled by the `install` command? It creates the directory, sets the permissions and move the files.
