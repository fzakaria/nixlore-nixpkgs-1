From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pdns-recursor: generate configuration in YAML
Date: Wed, 19 Feb 2025 07:27:03 +0000
Message-ID: <377801.c2667731199@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801#issuecomment-2667731199
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What added value do you see in returning the old options?

They are the most common settings: I think it's useful to have short-named aliases in the top-level (`dns.port` → `settings.incoming.port`), besides we don't cause unnecessary breaking changes.

Ironically supporting them requires less code that deprecating them (all those `mkRenamedOptionModule`).
