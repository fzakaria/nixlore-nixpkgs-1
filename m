From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation/podman: fix account-utils edge-case
Date: Fri, 11 Dec 2026 14:42:21 +0000
Message-ID: <591360.c7624003824@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360#issuecomment-7624003824
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like are talking past each other, sorry If i misunderstood something you said.
My point was, before my change every `machine.wait_for_unit("sockets.target")` was sequentially starting each machine and waiting for `sockets.target` to come up.
Because after that every machine was already running, `start_all()` was a no-op.

Now my change swapped this around so all machines get started in parallel by `start_all()` and only then waiting for the `sockets.target` unit on each machine.
