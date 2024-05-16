From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-sync-server: init at 2.1.2, nixos/lx-music-sync-server: init module
Date: Thu, 16 May 2024 12:35:24 +0000
Message-ID: <311637.c2115135402@nixpkgs.nixlore.dev>
In-Reply-To: <311637@nixpkgs.nixlore.dev>
References: <311637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311637#issuecomment-2115135402
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mutable data **must** live outside the Nix store.

Using `/var/log/lx-music-sync-server/` and `/var/lib/lx-music-sync-server` seems to be a potential choice. Although this can be easily implemented in its NixOS module, it's a bit harder to use this path if we run it directly, since root permission is needed or we must manually `mkdir` and `chmod` relevant files and directory for this program.

From my perspective, given that environment variables `LOG_PATH` and `DATA_PATH` can be set to change the program's behavior, we can just let users define these variable if they want to run it in CLI. For `systemd` services, a NixOS module can do all preparation.

Anyway, I'll still use `/var/{log,lib}/lx-music-sync-server/` unless there is a better option.
