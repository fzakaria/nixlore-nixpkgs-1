From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] manaplus: fix build, disable internalsdlgfx, move to by-name
Date: Wed, 25 Dec 2024 20:24:16 +0000
Message-ID: <366351.rc1897468140@nixpkgs.nixlore.dev>
In-Reply-To: <366351.rc1896130323@nixpkgs.nixlore.dev>
References: <366351@nixpkgs.nixlore.dev> <366351.rc1896130323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366351#discussion_r1897468140
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manaplus/package.nix b/pkgs/by-name/ma/manaplus/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    maintainers = [ ];
> +    description = "Free OpenSource 2D MMORPG client";
> +    homepage = "https://manaplus.org/";
> +    license = lib.licenses.gpl2Plus;
> +    broken = stdenv.hostPlatform.isDarwin;

Thanks, though I'm afraid I can't give any insights into why it's marked as broken on darwin. Looks like it could be made to work, but I don't have a darwin machine to debug it on.
