From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-cloudflare-exporter: 0.0.16 -> 0.3.0
Date: Fri, 15 Nov 2024 08:28:09 +0000
Message-ID: <336944.c2478220631@nixpkgs.nixlore.dev>
In-Reply-To: <336944@nixpkgs.nixlore.dev>
References: <336944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336944#issuecomment-2478220631
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rolling back the package to 0.0.14, cherry-picking this PR, and then invoking `nix-shell maintainers/scripts/update.nix --argstr path prometheus-cloudflare-exporter`: it updates the version and source hash but fails to update `vendorHash` even though it should have changed.

seems `gitUpdater` isn't enough -- is there a different updater to be using which handles the go vendorHash details?
