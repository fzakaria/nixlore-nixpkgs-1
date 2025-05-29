From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 07:12:13 +0000
Message-ID: <411966.r2877317945@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#pullrequestreview-2877317945
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `jitSupport = true;`

Please note that we build with jit support by default - but it's not actually enabled that way. Aka, when you build with `jitSupport = true` that does **not** mean you actually end up using JIT, yet. You'll need to use `(postgresql_18.override {...}).withJIT` to enable it.
