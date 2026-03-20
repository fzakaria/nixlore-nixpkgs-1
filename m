From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 20 Mar 2026 02:32:20 +0000
Message-ID: <370444.c4095014233@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4095014233
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one outstanding challenge i see with this, having used the flake repo for a while now, is that configurations using this are not reproducible: they depend on state from the generated secrets, meaning that switching to such a configuration in practice involves first switching to a configuration generating the credentials without yet depending on them.

whether that is something that can be adequately addressed is something I've yet to find a satisfying answer to - but if we want this handled in nixpkgs, I think that would be the main challenge here.
