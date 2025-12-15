From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Mon, 15 Dec 2025 15:23:38 +0000
Message-ID: <385143.c3656235776@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-3656235776
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther It might be! I don't know; I don't use dependency managers myself, I'm only using nix-channel and no flakes yet. Just like I assume anyone who uses the nix-channel-based autoUpgrade module don't use dependency managers — and these users are AFAIR the only ones who could benefit from using this PR.

The only thing requiring this to be a built-in feature in NixOS is the existence of the autoUpgrade module — removing the autoUpgrade module would definitely make sense to me as an alternative to landing this PR, to explicitly indicate that we don't support this use case.

But currently the autoUpgrade module is dangerous, in that it can leave a system vulnerable to known security vulnerabilities for days and sometimes weeks due to another totally unrelated package failing to build.
