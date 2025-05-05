From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/cloudflared-service: Add support for token based tunnels
Date: Mon, 05 May 2025 12:02:57 +0000
Message-ID: <404337.c2850775868@nixpkgs.nixlore.dev>
In-Reply-To: <404337@nixpkgs.nixlore.dev>
References: <404337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404337#issuecomment-2850775868
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your token would end up in /nix/store, thus world be readable.  in order to avoid this you have to use a file path evaluated on runtime (meaning not in the /nix/store, but e.g. /run/credentials/mysecret)
