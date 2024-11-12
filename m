From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macmon: init at v0.3.3
Date: Tue, 12 Nov 2024 00:19:08 +0000
Message-ID: <354348.rc1837329578@nixpkgs.nixlore.dev>
In-Reply-To: <354348.r2428354467@nixpkgs.nixlore.dev>
References: <354348@nixpkgs.nixlore.dev> <354348.r2428354467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354348#discussion_r1837329578
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/macmon/default.nix b/pkgs/os-specific/darwin/macmon/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/vladkens/macmon";
> +    description = "Sudoless performance monitoring for Apple Silicon processors";
> +    platforms = platforms.darwin;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ schrobingus ];
> +  };
> +}

```suggestion
  meta = {
    homepage = "https://github.com/vladkens/macmon";
    description = "Sudoless performance monitoring for Apple Silicon processors";
    platforms = lib.platforms.darwin;
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ schrobingus ];
  };
}
```
As per #208242
