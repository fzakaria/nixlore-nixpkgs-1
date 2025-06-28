From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Sat, 28 Jun 2025 09:24:04 +0000
Message-ID: <396399.c3015138511@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-3015138511
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sg-qwt in both situations (no network, and systems that have services that require it) I'm wondering if it may be better to have `tailscale-autoconnect` `wantedBy` `tailscaled.service`, so it can be retried, but it will not cause `multi-user.target` to wait for it.
