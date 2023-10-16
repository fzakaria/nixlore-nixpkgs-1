From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-sync-server: init at 2.1.66
Date: Mon, 16 Oct 2023 16:58:18 +0000
Message-ID: <261166.rc1360986909@nixpkgs.nixlore.dev>
In-Reply-To: <261166.patch.c305510073b8@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev> <261166.patch.c305510073b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166#discussion_r1360986909
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
> @@ -0,0 +1,34 @@
> [...]
> +, protobuf
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "anki-sync-server";
> +  version = anki.version;
> +  src = anki.src;
> +  cargoLock = anki.cargoLock;

nonblocking nit:

```suggestion
  inherit (anki) version src cargoLock;
```
