From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Tue, 29 Oct 2024 21:42:00 +0000
Message-ID: <312995.rc1821567409@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.602605237b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1821567409
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lh3/fermi2";
> +    description = "Successor of fermi, a whole genome de novo assembler based on the FMD-index for large genomes ";
> +    mainProgram = "fermi2";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ apraga ];
> +    platforms = platforms.unix;

I think this is only supported by x86-64 so that needs to be specified.
```suggestion
    platforms = lib.intersectLists lib.platforms.x86_64 lib.platforms.unix;
```
