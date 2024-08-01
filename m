From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revive: ensure go on PATH, re-enable tests
Date: Thu, 01 Aug 2024 15:00:25 +0000
Message-ID: <331346.rc1700355294@nixpkgs.nixlore.dev>
In-Reply-To: <331346.rc1699184467@nixpkgs.nixlore.dev>
References: <331346@nixpkgs.nixlore.dev> <331346.rc1699184467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331346#discussion_r1700355294
X-GitHub-Login: yurrriq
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

Thanks. I've removed `buildInputs` and rebased and force pushed.
