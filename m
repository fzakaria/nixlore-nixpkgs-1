From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: add an "extraArgs" option
Date: Sun, 08 Jun 2025 09:45:00 +0000
Message-ID: <414825.c2953829006@nixpkgs.nixlore.dev>
In-Reply-To: <414825@nixpkgs.nixlore.dev>
References: <414825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414825#issuecomment-2953829006
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol my use case is in debugging intermittent and infrequent DNS anomalies. the kind which i can't reproduce on-demand, and have to approach it by cranking up the logging to capture traces in-the-wild, tweak some config in response (not necessarily a `bind` config, but networking, `rlimit`, etc), and then check in again the next day to see if the anomalies are fixed. `man named` showed me some CLI options that will help in this, and i set out adding them to my nix config. `extraArgs` is a decently common nixpkgs idiom for achieving that (i count 86 nixpkgs services with such an option), so it's what i reached for here.
