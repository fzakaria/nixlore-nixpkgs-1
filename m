From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockpit: add listenAddress and listenPort
Date: Tue, 18 Jun 2024 23:41:52 +0000
Message-ID: <320564.c2177258792@nixpkgs.nixlore.dev>
In-Reply-To: <320564@nixpkgs.nixlore.dev>
References: <320564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320564#issuecomment-2177258792
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Why not an option to set ListenStream directly? That could be set to `0.0.0.0:${cfg.port}`.

BTW for this to get merged you will need to add a NixOS test for that. It would be mostly a copypaste from the one already there. The way it is it will not work properly if changing the port because cockpit does a origin check and you need to add in the settings which origins are allowed.
