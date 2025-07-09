From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perses: fix platform
Date: Wed, 09 Jul 2025 17:02:57 +0000
Message-ID: <423807.r3002329760@nixpkgs.nixlore.dev>
In-Reply-To: <423807@nixpkgs.nixlore.dev>
References: <423807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423807#pullrequestreview-3002329760
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`lib.platforms.unix` *includes* darwin already. So this is exactly what you'd expect.

But with this change, this package will not be built on hydra anymore. We need `meta.platforms` to do that.

So my "request changes" means: No, we should not do that.
