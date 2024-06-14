From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Fri, 14 Jun 2024 16:58:07 +0000
Message-ID: <319759.c2168426608@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2168426608
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to provide a custom `npmConfigHook` that doesn't call `npm rebuild`, or patch the current hook if that's possible. I'll look further into it later which may be multiple days.

Other packages that depend on node-canva just accepted to pull these dependencies:

https://github.com/NixOS/nixpkgs/blob/23bcbb6dfd7ba49ef8d9326f4784f5d83545503e/pkgs/development/node-packages/overrides.nix#L466-L475

https://github.com/NixOS/nixpkgs/blob/23bcbb6dfd7ba49ef8d9326f4784f5d83545503e/pkgs/by-name/je/jellyfin-web/package.nix#L12-L16
