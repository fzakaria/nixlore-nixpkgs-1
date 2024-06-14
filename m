From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Fri, 14 Jun 2024 13:00:59 +0000
Message-ID: <319759.r2118334260@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#pullrequestreview-2118334260
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

giflib is actually an optional dependency of canvas and it’s one that Bruno does not use. This fails only on Darwin machines that happen to have giflib installed via Homebrew (at least that’s the situation I’ve seen before). 

In my opinion, this is an upstream issue with how canvas determines whether or not to compile with giflib; it hard codes a home brew lookup into its setup script but then expects that lib to be in the path when building. 

Here’s the full context the last time we looked at the issue: https://github.com/NixOS/nixpkgs/issues/296681
