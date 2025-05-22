From: "qenya" <qenya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.tailscale: tailscaled-autoconnect.service fails with extraUpFlags --login-server
Date: Thu, 22 May 2025 00:03:41 +0000
Message-ID: <399578.c2899537906@nixpkgs.nixlore.dev>
In-Reply-To: <399578@nixpkgs.nixlore.dev>
References: <399578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399578#issuecomment-2899537906
X-GitHub-Login: qenya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is just simple misconfiguration, not a bug. `extraUpFlags` is a list of command-line arguments that are passed to the `tailscale up` command; it doesn't care how the command parses them into key-value pairs. The multi-word flags should be split up, like this: `extraUpFlags = [ "--login-server" "https://example.com" ];`
