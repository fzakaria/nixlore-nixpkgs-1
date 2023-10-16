From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-sync-server: init at 2.1.66
Date: Mon, 16 Oct 2023 16:57:32 +0000
Message-ID: <261166.rc1360985054@nixpkgs.nixlore.dev>
In-Reply-To: <261166.patch.c305510073b8@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev> <261166.patch.c305510073b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166#discussion_r1360985054
X-GitHub-Login: h7x4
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

Seems as if it should be possible to build on all platforms.

```suggestion
  meta = with lib; {
    description = "Standalone official anki sync server";
    homepage = "https://apps.ankiweb.net";
    license = with licenses; [ agpl3Plus ];
    platforms = platforms.all;
    maintainers = with maintainers; [ martinetd ];
    mainProgram = "anki-sync-server";
  };
```
