From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayplacer: init at 1.4.0
Date: Tue, 21 Jan 2025 18:25:28 +0000
Message-ID: <375601.rc1924192468@nixpkgs.nixlore.dev>
In-Reply-To: <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
References: <375601@nixpkgs.nixlore.dev> <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375601#discussion_r1924192468
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/displayplacer/package.nix b/pkgs/by-name/di/displayplacer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    description = "A macOS command-line utility to configure multi-display resolutions and arrangements.";
> +    homepage = "https://github.com/jakehilborn/displayplacer";
> +    changelog = "https://github.com/jakehilborn/displayplacer/releases/tag/v${version}";
> +    mainProgram = "displayplacer";
> +    platforms = platforms.darwin;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ametzger ];
> +  };

```suggestion
  meta = {
    description = "Command-line utility for macOS to configure multi-display resolutions and arrangements";
    homepage = "https://github.com/jakehilborn/displayplacer";
    changelog = "https://github.com/jakehilborn/displayplacer/releases/tag/v${finalAttrs.version}";
    mainProgram = "displayplacer";
    platforms = lib.platforms.darwin;
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ametzger ];
  };
```
