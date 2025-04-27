From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Sun, 27 Apr 2025 12:34:40 +0000
Message-ID: <402086.rc2062616811@nixpkgs.nixlore.dev>
In-Reply-To: <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2062616811
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mkdir -p "$out/bin"
> +    head -n2 ./pkl-cli/build/executable/jpkl | sed 's%java%${jdk}/bin/java%' > "$out/bin/pkl"
> +    tail -n+3 ./pkl-cli/build/executable/jpkl >> "$out/bin/pkl"
> +    chmod 755 "$out/bin/pkl"
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };
  
```
