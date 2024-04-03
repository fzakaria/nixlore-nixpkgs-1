From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Wed, 03 Apr 2024 09:25:52 +0000
Message-ID: <276491.rc1549331797@nixpkgs.nixlore.dev>
In-Reply-To: <276491.rc1547112597@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.rc1547112597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1549331797
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Deterministically output each input argument in a color assigned to it";
> +    homepage = "https://git.sleeping.town/wonder/colstr";
> +    license = with licenses; [ cc0 ];
> +    maintainers = with maintainers; [ annaaurora ];
> +    mainProgram = "colstr";

It could of course be `platforms.all` or `platforms.unix ++ platforms.windows`, the only important thing being that it's defined and covers four Hydra platforms.
