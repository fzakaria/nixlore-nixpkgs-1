From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: low-tech solution for removing hls plugins
Date: Sun, 17 Mar 2024 19:12:58 +0000
Message-ID: <296698.c2002583663@nixpkgs.nixlore.dev>
In-Reply-To: <296698@nixpkgs.nixlore.dev>
References: <296698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296698#issuecomment-2002583663
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they changed the plugins from being separate cabal packages to being one cabal package with multiple components. That is a significant difference for use because now all of hls builds in one nix-derivation instead of dozens. I think this means that a) what you want to achieve is even easier: Simply disable the stan flag and then hls-stan-plugin won’t be build. However now the hls derivation depends directly on stan and we probably want to set that dependency to null.
