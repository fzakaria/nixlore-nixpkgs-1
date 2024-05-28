From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] violet: init at 0.4.6
Date: Tue, 28 May 2024 13:57:10 +0000
Message-ID: <315319.rc1617295762@nixpkgs.nixlore.dev>
In-Reply-To: <315319.patch.8f2509d79f29@nixpkgs.nixlore.dev>
References: <315319@nixpkgs.nixlore.dev> <315319.patch.8f2509d79f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315319#discussion_r1617295762
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/violet/package.nix b/pkgs/by-name/vi/violet/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    description = "Lightweight STUN/TURN server";
> +    homepage = "https://github.com/paullouisageneau/violet";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ oluceps ];
> +    mainProgram = "violet";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Lightweight STUN/TURN server";
    homepage = "https://github.com/paullouisageneau/violet";
    license = lib.licenses.gpl2Only;
    mainProgram = "violet";
    maintainers = with lib.maintainers; [ oluceps ];
    platforms = lib.platforms.all;
  };
```

https://github.com/NixOS/nixpkgs/issues/208242
