From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 7.0.3 -> 7.0.5 and add darwin
Date: Mon, 14 Oct 2024 18:09:02 +0000
Message-ID: <343384.rc1799913674@nixpkgs.nixlore.dev>
In-Reply-To: <343384.patch.8f036af4ec09@nixpkgs.nixlore.dev>
References: <343384@nixpkgs.nixlore.dev> <343384.patch.8f036af4ec09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343384#discussion_r1799913674
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
> @@ -1,116 +1,19 @@
> [...]
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-darwin" ];
>      maintainers = with maintainers; [ atila justanotherariel ];
>    };
> -}
> +in
> +  if stdenv.isDarwin then callPackage ./darwin.nix { inherit pname version; }
> +  else callPackage ./linux.nix { inherit pname version meta; }

Shouldn't the `meta` be exported for/from both derivations?
