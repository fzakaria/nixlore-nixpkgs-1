From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskellPackages: Assorted build fixes
Date: Wed, 18 Sep 2024 21:29:25 +0000
Message-ID: <342755.rc1765746866@nixpkgs.nixlore.dev>
In-Reply-To: <342755.patch.33d29abe3484@nixpkgs.nixlore.dev>
References: <342755@nixpkgs.nixlore.dev> <342755.patch.33d29abe3484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342755#discussion_r1765746866
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1912,6 +1918,9 @@ self: super: {
>    # https://github.com/Gabriella439/Haskell-Pipes-HTTP-Library/pull/17
>    pipes-http = doJailbreak super.pipes-http;
> 
> +  # 2024-09-18: transformers <0.6
> +  pipes-extras = doJailbreak super.pipes-extras;

Why is this necessary? It was fixed in revision 7: https://hackage.haskell.org/package/pipes-extras-1.0.15/revisions/

If revisions are not applied here, wouldn't it make sense to have an assertion on the version? Since future releases will have this patched.
