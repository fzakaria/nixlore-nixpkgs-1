From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Thu, 25 Jul 2024 08:54:20 +0000
Message-ID: <317881.c2249816254@nixpkgs.nixlore.dev>
In-Reply-To: <317881@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#issuecomment-2249816254
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange I followed your suggestion and exposed the functionality of compiling `caddy` with plugins (`caddy-with-plugins`) as a `passthru` function. These changes are documented in the latest edit of this PR's description. I did have issues with using `xcaddy`, though. Every method that I've seen which uses `xcaddy` seems to require bypassing the Nix sandbox to allow network connectivity during the build process, via the `outputHash` fixed-output derivation. Wouldn't it be more idiomatic to not use `xcaddy`? [This section](https://github.com/caddyserver/xcaddy?tab=readme-ov-file#warning-pro-tip) of `xcaddy`'s GitHub page suggests not using it if it conflicts too much with one's build system.
