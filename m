From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Mon, 24 Nov 2025 14:21:34 +0000
Message-ID: <375635.c3571031905@nixpkgs.nixlore.dev>
In-Reply-To: <375635@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#issuecomment-3571031905
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya It looks like ClamAV expects to receive the descriptor from systemd too with socket-activation too, see https://github.com/Cisco-Talos/clamav/blob/c73755d3fc130b0c60ccf4e8f8d28c62fc58c95b/clamd/clamd.c#L758.

There are a few approaches possible to resolve this:
1. Stop using socket activation -- which I think is bad as ClamAV doesn't implement sd-notify, and upstream systemd units use socket-activation
2. Include TCP streams in socket activation too -- this works well locally, however note that ClamAV does not support multiple `TCPAddr` with this approach, see https://github.com/Cisco-Talos/clamav/blob/c73755d3fc130b0c60ccf4e8f8d28c62fc58c95b/clamd/tcpserver.c#L70.
3. Use socket activation if no TCP stream is used, and no socket activation otherwise?

I've already got changes for (2) locally and a test added to check TCP works. Which one would you prefer?
