From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redpanda-connect: init at 4.47.1
Date: Wed, 12 Feb 2025 14:13:15 +0000
Message-ID: <381463.c2653830058@nixpkgs.nixlore.dev>
In-Reply-To: <381463@nixpkgs.nixlore.dev>
References: <381463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381463#issuecomment-2653830058
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is problematic because that repo contains code under multiple licenses, as explained [here](https://github.com/redpanda-data/connect/tree/main/licenses).

Although they don't go into details, the list of "community" (licensed under Apache-2.0) and "enterprise" (licensed under RCL - Redpanda Community Licence) is available [here](https://github.com/redpanda-data/connect/blob/main/public/components/all/package.go).

I don't think the package in NixOS should contain the enterprise plugins to be honest, because they are not Open Source.

I would, however, probably build the module in a way that allows users to turn on those plugins in their builds. I would probably expose a module argument that controls whether those plugins are included (by default false).

On the implementation side, a patch removing those plugins from the import section would probably be enough.

An alternative is maintaining a flake. I would probably reach out to Redpanda and ask them if they would be willing to host one.
