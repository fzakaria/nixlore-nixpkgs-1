From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Sun, 08 Sep 2024 20:17:28 +0000
Message-ID: <336824.c2336812359@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2336812359
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first thought is that if we want fuzzy versions, this should be up to the package to declare. Replacing nuget x.y.z with source-built x.y.z should _usually_ be fine, but doing fuzzy matching like x.y.\* could be more likely to introduce unexpected issues?

Alternatively, instead of doing version matching, we could simply have a `insteadOfNuget` inputs set? An attrset mapping nuget names to derivations to be used _instead of_ what is listed in deps.nix.

This has the pro _and_ con of being more explicit about which inputs are handled by nuget and which come from nixpkgs.
