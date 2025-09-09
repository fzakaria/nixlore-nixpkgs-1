From: "qenya" <qenya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.tailscale: tailscaled-autoconnect.service fails with extraUpFlags --login-server
Date: Tue, 09 Sep 2025 17:40:48 +0000
Message-ID: <399578.c3271694300@nixpkgs.nixlore.dev>
In-Reply-To: <399578@nixpkgs.nixlore.dev>
References: <399578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399578#issuecomment-3271694300
X-GitHub-Login: qenya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems correct, based on this:
```
$ tailscale up --help
[snip]
  --accept-dns, --accept-dns=false
    	accept DNS configuration from the admin panel (default true)
[snip]
  --login-server string
    	base URL of control server (default https://controlplane.tailscale.com)
```
I agree it's a bit weird that Tailscale seem to have designed their CLI to have different syntax for some flags than others, and their [online documentation](https://tailscale.com/kb/1241/tailscale-up) even reports it inaccurately, but it's not a NixOS bug - there doesn't seem to be any indication that NixOS isn't accurately passing the flags you specify to Tailscale.
