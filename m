From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elm-land: fix elm-land build
Date: Sat, 15 Feb 2025 15:25:13 +0000
Message-ID: <382339.c2660970619@nixpkgs.nixlore.dev>
In-Reply-To: <382339@nixpkgs.nixlore.dev>
References: <382339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382339#issuecomment-2660970619
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is far from mergeable, but it works for someone that really needs elm-land 0.20.1. Problems:
* We use pre-built files from registry.npmjs.org instead of building them from github source
* Since we use pre-built files from registry.npmjs.org we have to vendor in package-lock.json (from GitHub)
* It does not work on aarch64-linux, because elm does not ship a binary for this platform. A potential solution is to not use official elm binaries but https://www.npmjs.com/package/@lydell/elm
* I don't know if it is possible to write a NixOS Test for it, because both `elm-land server` and `elm-land build` need Internet connection to do Elm stuff.
