From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix client/server passthru with overrideAttrs
Date: Tue, 17 Jun 2025 15:22:11 +0000
Message-ID: <417579.c2980805362@nixpkgs.nixlore.dev>
In-Reply-To: <417579@nixpkgs.nixlore.dev>
References: <417579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417579#issuecomment-2980805362
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could potentially make `client = ...` a `mkClient = attrs: ...` and pass `common // { inherit (finalAttrs) version src }` to it or something like that. This would allow overriding those two on `mariadb` and have a matching client.

But it could also be confusing, because *some* attributes will be propagated to `client`, while others won't. So maybe that's more harm than good?
