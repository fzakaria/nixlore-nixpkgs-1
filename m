From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Wed, 22 Jan 2025 11:57:55 +0000
Message-ID: <340136.c2607052980@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2607052980
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased onto latest `master` and added more changes to integrate better with nginx. One of those changes prevents a systemd service ordering deadlock I ran into (nginx wanting to start after acme, but acme wanting to start after nginx). The other changes make nginx's enableACME option tlsMode-agnostic, so no webroot is uselessly set, etc.

I still didn't manage to write any NixOS tests, feels overwhelmingly complicated here, idk... I am running this rebased onto nixos-24.11, which works fine.
