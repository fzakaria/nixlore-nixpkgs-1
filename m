From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Wed, 30 Apr 2025 11:28:36 +0000
Message-ID: <402086.rc2068474717@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2063641762@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2063641762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2068474717
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    head -n2 ./pkl-cli/build/executable/jpkl | sed 's%java%${jdk}/bin/java%' > "$out/bin/pkl"
> +    tail -n+3 ./pkl-cli/build/executable/jpkl >> "$out/bin/pkl"
> +    chmod 755 "$out/bin/pkl"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

I for one don't think in that case that having a script to update the drv is crucial, we would need to check if patches are still relevant nevertheless. Plus your script @dtomvan gets the latest commit correct? I think it should rather take the commit tagged with the version we try to update the drv to
