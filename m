From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Agda 2.6.4 updates
Date: Wed, 25 Oct 2023 12:03:08 +0000
Message-ID: <262814.c1779118119@nixpkgs.nixlore.dev>
In-Reply-To: <262814@nixpkgs.nixlore.dev>
References: <262814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262814#issuecomment-1779118119
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but is it completely unreasonable to maintain Agda outside of the main haskell package set, so that we can choose when to update it/ potentially support multiple versions?

If it's easy enough to decouple from the Haskell package set sufficiently then I think this is a great idea. But since `Agda` itself is written in Haskell, there are going to be some dependencies. We can fix an agda version or several in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml`, and as long as these work with the rest of the Haskell package set, everything is fine. We'd still need to keep the compatibility matrix of agda libraries somewhere. Would you want to have one version of every agda library per agda version, or one agda-global version of every library?
