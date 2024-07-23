From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: add headless mode support
Date: Tue, 23 Jul 2024 11:01:32 +0000
Message-ID: <328862.r2193636551@nixpkgs.nixlore.dev>
In-Reply-To: <328862@nixpkgs.nixlore.dev>
References: <328862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328862#pullrequestreview-2193636551
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is already `rustdesk-server`, which is well-defined with a firewall and restricted user permissions. 

I believe the use case for `rustdesk --service` is for situations where you don't have the possibility of installing `rustdesk-server`. But I may be wrong.

If there is really a need for this `rustdesk --service` in NixOS I worry people will use it over the rustdesk-server, so we should make it clear that rustdesk-server is the prefered option. This is already a problem with people using the outdated `pkgs.rustdesk` over the much better `rustdesk-flutter`.

Anyways, this service definition is quite lacking, I would refer to the `rustdesk-server` module to improve it before moving forward.
