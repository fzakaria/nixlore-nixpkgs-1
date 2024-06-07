From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Fri, 07 Jun 2024 21:49:21 +0000
Message-ID: <317881.c2155618489@nixpkgs.nixlore.dev>
In-Reply-To: <317881@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#issuecomment-2155618489
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Blocking due to [#259275 (comment)](https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1962974820).

Maybe I'm misunderstanding, but it seems that (to your point about `lib.fakeHash`), it *is* being used for `vendorHash`. When I try to compile `caddy` with plugin(s) with `vendorHash = ""`, it specifies `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=`, not the default `vendorHash` of `caddy`. Also, I thought `passthru` was for attributes that don't affect the build itself. Are you suggesting something like using `passthru` along with a wrapper for a package of `caddy` with external plugins? Something like [this](https://github.com/NixOS/nixpkgs/blob/573a75cb4ac63cce91d4e7d003f5779ff9c7cae9/pkgs/development/tools/gauge/wrapper.nix#L48)?
