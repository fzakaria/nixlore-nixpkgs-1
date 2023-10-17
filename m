From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-sync-server: init at 2.1.66
Date: Tue, 17 Oct 2023 09:36:33 +0000
Message-ID: <261166.rc1361818079@nixpkgs.nixlore.dev>
In-Reply-To: <261166.rc1360985054@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev> <261166.rc1360985054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166#discussion_r1361818079
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "Standalone official anki sync server";
> +    homepage = "https://apps.ankiweb.net";
> +    license = with licenses; [ agpl3Plus ];
> +    maintainers = with maintainers; [ martinetd ];
> +  };

hah! I'll remove platform again in a bit when I get home, thanks for pointing it out.

(Though to be fair looking at this I'm pretty dubious that anki-sync-server would work on wasm32-wasi, so I'm not sure how much I'd trust the default... It's probably good enough until someone actually goes and checks)
