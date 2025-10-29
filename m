From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 29 Oct 2025 17:18:08 +0000
Message-ID: <388463.c3462759111@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3462759111
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've identified one of the config issues that I was facing earlier. I need to add an empty line to the beginning of `extraConfig`, otherwise the config will contain a line like this `sieve_plugins = userdb static {` (where `userdb static {` is the beginning of `extraConfig` in this example) and dovecot will error out. So in conclusion, a newline seems to be missing somewhere before `extraConfig`.
