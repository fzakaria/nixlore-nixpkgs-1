From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Sun, 15 Jun 2025 14:24:45 +0000
Message-ID: <416320.c2973946058@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-2973946058
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro with a NixOS container with just `services.technitium-dns-server.enable = true;`. Worked around with: `systemd.services.technitium-dns-server.serviceConfig.DynamicUser = lib.mkForce false;`. So you could use that for now. Don't know how to fix this properly without breaking existing `technitium-dns-server` installations...
