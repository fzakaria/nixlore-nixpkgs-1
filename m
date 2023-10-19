From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildEnv`: not referencing all of its inputs
Date: Thu, 19 Oct 2023 17:29:01 +0000
Message-ID: <261454.c1771422675@nixpkgs.nixlore.dev>
In-Reply-To: <261454@nixpkgs.nixlore.dev>
References: <261454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261454#issuecomment-1771422675
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system.includeBuildDependencies` is definitely an heavier hammer than what I'm looking for.

I don't know how much linking the input like i described on my last comment would necessarily raise the closure size (it will still need to be present during evaluation, although it's clear to collect on the next `nix gc`).

I think we end up doing a manual version of #180529 (with sweat and tears). I like your idea there (although I have no idea how to achieve that!!).
