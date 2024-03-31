From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Sun, 31 Mar 2024 13:03:44 +0000
Message-ID: <298983.c2028716956@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2028716956
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before:
someone would have to add `restartTriggers = [ "{./secret-that-shouldnt-be-in-the-nix-store.txt}" ]` for it to end up in the nix store, and for the restart trigger to actually work. `restartTriggers = [ ./secret-that-shouldnt-be-in-the-nix-store.txt ]` would not include the secret in the nix store, but also fail to restart the service as expected, making its inclusion pointless.

after:
`restartTriggers = [ ./secret-that-shouldnt-be-in-the-nix-store.txt ]` would include the secret in the nix store, and restart the service as expected.

Anyone that wants to use secrets as their restart triggers either have broken restart triggers, or are already writing secrets into the nix store.
