From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpd: init at R117-15572.B
Date: Tue, 11 Jun 2024 21:07:26 +0000
Message-ID: <263902.rc1635482458@nixpkgs.nixlore.dev>
In-Reply-To: <263902.patch.ccc9c2732870@nixpkgs.nixlore.dev>
References: <263902@nixpkgs.nixlore.dev> <263902.patch.ccc9c2732870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263902#discussion_r1635482458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpd/package.nix b/pkgs/by-name/vp/vpd/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm0755 --target-directory=$out/bin vpd
> +    wrapProgram $out/bin/vpd --prefix PATH : ${lib.makeBinPath [ flashrom ]}
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru.updateScript = gitUpdater { rev-prefix = "release-R"; };

```
