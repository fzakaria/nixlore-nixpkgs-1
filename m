From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-generator: error formatting zram device
Date: Sun, 13 Jul 2025 20:16:45 +0000
Message-ID: <422415.c3067279328@nixpkgs.nixlore.dev>
In-Reply-To: <422415@nixpkgs.nixlore.dev>
References: <422415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422415#issuecomment-3067279328
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary isn't available during the initrd when systemd is configuring things. Maybe `boot.initrd.systemd.extraBin` will be helpful. Normal `environment.systemPackages` do not end up in the initrd afaik, so use the former option to add what you need.
