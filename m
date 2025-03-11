From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Tue, 11 Mar 2025 06:47:43 +0000
Message-ID: <387127.rc1988511370@nixpkgs.nixlore.dev>
In-Reply-To: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r1988511370
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mainProgram = "goldboot";
> +    description = "Immutable infrastructure for the desktop!";
> +    homepage = "https://github.com/fossable/goldboot";
> +    license = licenses.agpl3Plus;
> +    sourceProvenance = with sourceTypes; [ fromSource ];
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ cilki ];
> +  };

Can you also move `meta` block to the end?
```suggestion
  meta = {
    mainProgram = "goldboot";
    description = "Immutable infrastructure for the desktop!";
    homepage = "https://github.com/fossable/goldboot";
    license = lib.licenses.agpl3Plus;
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ cilki ];
  };
```
- #208242
