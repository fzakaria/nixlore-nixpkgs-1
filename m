From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martian-grotesk: init at 1.0.0
Date: Sun, 22 Jun 2025 02:05:37 +0000
Message-ID: <418853.rc2160200596@nixpkgs.nixlore.dev>
In-Reply-To: <418853.patch.ada3b47b1641@nixpkgs.nixlore.dev>
References: <418853@nixpkgs.nixlore.dev> <418853.patch.ada3b47b1641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418853#discussion_r2160200596
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/martian-grotesk/package.nix b/pkgs/by-name/ma/martian-grotesk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 -t $out/share/fonts/opentype/ ./otf/*.otf
> +
> +    runHook postInstall
> +  '';
> +

One more suggestion, this one would automatically create a pull request when there is an update. (You'd also need to add nix-update-script at the top.)

```suggestion

passthru.updateScript = nix-update-script { };

```
