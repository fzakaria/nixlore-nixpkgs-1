From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Wed, 30 Jul 2025 13:16:44 +0000
Message-ID: <417132.c3136320269@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3136320269
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped Your nix-shell probably also doesn't have `$NIX_BUILD_TOP` set? This is a regression in behavior where this was previously suppressed. I guess there are a few non-standard places where `$stdenv/setup` is sourced where we run into this.

Edit: I don't seem to be able to reproduce an error with your command. What error do you get?
