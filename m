From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Thu, 19 Sep 2024 17:09:04 +0000
Message-ID: <337030.c2361712413@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2361712413
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that rundeps should be unconditionally added to any packages, regardless of whether they're part of Nixpkgs. It goes against the idea of only depending on the derivations that are actually used/referenced (a la `strictDeps`).

re: closure size, at least [it respects `meta.platforms`](https://github.com/NixOS/nixpkgs/blob/e9b28498103f768e9a5c2f194db400bf1f17208a/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L94-L98). Though when that's omitted it falls back to the full set that the SDK supports.
If at all possible, I'd prefer that foreign arch packages were never downloaded unless cross-compiling.
