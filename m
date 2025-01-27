From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Mon, 27 Jan 2025 18:38:35 +0000
Message-ID: <374944.c2616605660@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2616605660
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it becomes necessary, we could inline everything (it becomes quite a mess!). If there's a way to have parallel derivations for the same package, each with different platform support, I'd be delighted to learn how.

For my own package, `spotube`, I inlined everything:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sp/spotube/package.nix

If you look before and after the last commit you can see 2 different ways of putting everything in the same file:
- before: there are two different derivations in the same file, and the a conditional deciding which should be chosen
- after: many lib.optional* stuff, but less duplication

If you don't want to inline everything, it's fine
