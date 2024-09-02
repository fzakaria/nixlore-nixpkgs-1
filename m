From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.2.3 -> 1.3.0
Date: Mon, 02 Sep 2024 08:14:43 +0000
Message-ID: <337324.rc1740505299@nixpkgs.nixlore.dev>
In-Reply-To: <337324.patch.49f22b076d68@nixpkgs.nixlore.dev>
References: <337324@nixpkgs.nixlore.dev> <337324.patch.49f22b076d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337324#discussion_r1740505299
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -37,45 +37,51 @@
> [...]
>  
> -  prePatch = ''
> -    # Patch 404 repos
> -    substituteInPlace Cargo.lock --replace-fail "fufesou" "rustdesk-org";
> -    substituteInPlace Cargo.toml --replace-fail "fufesou" "rustdesk-org";
> -    substituteInPlace libs/enigo/Cargo.toml --replace-fail "fufesou" "rustdesk-org";
> +  postPatch = ''
> +    ln -fs ${./Cargo.lock} Cargo.lock

This should have a comment explaining when we can stop doing this.
