From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at v1.4.0
Date: Sat, 07 Jun 2025 19:34:19 +0000
Message-ID: <414826.rc2134103866@nixpkgs.nixlore.dev>
In-Reply-To: <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
References: <414826@nixpkgs.nixlore.dev> <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414826#discussion_r2134103866
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libadwaita
> +    libportal
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/AlexanderVanhee/Gradia/releases/tag/${finalAttrs.version}";

Nit/**optional**:
```suggestion
    changelog = "https://github.com/AlexanderVanhee/Gradia/releases/tag/${finalAttrs.src.tag}";
```
Some people prefer one or the other, both is fine. There is benefits to both. You don't have to change anything here, just wanted to point out there might be a different pattern that is emerging here. No docs about it though, so feel free to ignore!
