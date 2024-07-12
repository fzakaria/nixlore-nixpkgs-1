From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Fri, 12 Jul 2024 02:51:45 +0000
Message-ID: <278529.rc1675042115@nixpkgs.nixlore.dev>
In-Reply-To: <278529.patch.bceebe8702d0@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.patch.bceebe8702d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1675042115
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  meta = with lib; {
> +    description = "Forensic imager for media acquisition";
> +    mainProgram = "guymager";
> +    homepage = "https://guymager.sourceforge.io";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.gpl2Only;

```suggestion
  meta = {
    description = "Forensic imager for media acquisition";
    mainProgram = "guymager";
    homepage = "https://guymager.sourceforge.io";
    maintainers = with lib.maintainers; [ d3vil0p3r ];
    platforms = lib.platforms.unix;
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    license = lib.licenses.gpl2Only;
```
might be helpful to add a comment as to what the bytecode is coming from?
