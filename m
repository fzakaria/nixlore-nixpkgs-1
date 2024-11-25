From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/telegraf: Missing path for `smartctl` (from the `smartmontools` package)
Date: Mon, 25 Nov 2024 15:16:27 +0000
Message-ID: <270225.c2498300133@nixpkgs.nixlore.dev>
In-Reply-To: <270225@nixpkgs.nixlore.dev>
References: <270225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270225#issuecomment-2498300133
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current [implementation](https://github.com/nix-community/srvos/blob/1cccd525fb0c2b1a4f838ffb9f16882b32b544c2/nixos/mixins/telegraf.nix#L139) in srvos allows everyone (= other) to execute smartctl. Please consider limiting the permissions e.g. `permissions = "u=x,g=x,o=";` before integrating the wrapper in nixpkgs.
