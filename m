From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Wed, 03 Apr 2024 18:40:24 +0000
Message-ID: <299580.c2035331740@nixpkgs.nixlore.dev>
In-Reply-To: <299580@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#issuecomment-2035331740
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since curl 8.7.0 switched to rustls-ffi 0.12 I think this will break the optional `withRustls` feature unless that derivation is bumped [from 0.10](https://github.com/NixOS/nixpkgs/blob/c841de7569eb84d531e7a52c8f34099d22cfe521/pkgs/development/libraries/rustls-ffi/default.nix#L5). That's a little tricky because Apache HTTPD also depends on the rustls-ffi derivation, but that project hasn't updated for 0.12.

@LeSuisse Do you have any thoughts? Is the best approach to split the rustls-ffi package into two versions? As an upstream maintainer of rustls-ffi I'm interested in trying to pitch in with the downstream packaging but would appreciate input before I start making PRs. Also happy to chat elsewhere if this is too off-topic for the curl update.
