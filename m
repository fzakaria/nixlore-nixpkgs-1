From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revive: ensure go on PATH, re-enable tests
Date: Wed, 31 Jul 2024 22:52:02 +0000
Message-ID: <331346.rc1699185845@nixpkgs.nixlore.dev>
In-Reply-To: <331346.rc1699184467@nixpkgs.nixlore.dev>
References: <331346@nixpkgs.nixlore.dev> <331346.rc1699184467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331346#discussion_r1699185845
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -33,16 +33,15 @@ buildGoModule rec {
> [...]
> -  # --- FAIL: TestTimeNaming (0.00s)
> -  # --- FAIL: TestUnhandledError (0.00s)
> -  # --- FAIL: TestUnhandledErrorWithBlacklist (0.00s)
> -  doCheck = false;
> +  allowGoReference = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ go ];

Since you are already explicitly referencing go in `postFixup`, there's no need for it to be in `buildInputs`
