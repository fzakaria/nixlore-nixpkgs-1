From: "cinderisles" <cinderisles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.tailscale: tailscaled-autoconnect.service fails with extraUpFlags --login-server
Date: Tue, 09 Sep 2025 16:49:17 +0000
Message-ID: <399578.c3271513234@nixpkgs.nixlore.dev>
In-Reply-To: <399578@nixpkgs.nixlore.dev>
References: <399578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399578#issuecomment-3271513234
X-GitHub-Login: cinderisles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qenya this sort of works for me. `extraUpFlags = [ "--login-server" "https://example.com" ];` works fine, but if I follow the same pattern for other flags such as `--accept-dns`, the tailscaled-autoconnect script fails because of bad arguments

this works

`extraUpFlags = [ "--login-server" "https://example.com" "--accept-dns=false" ];`

but this doesnt

`extraUpFlags = [ "--login-server" "https://example.com" "--accept-dns" "false" ];`

confusingly, this also doesn't work

`extraUpFlags = [ "--login-server=https://example.com" "--accept-dns=false" ];`

maybe it gets parsed wrong because one is a URL and the other is a boolean
