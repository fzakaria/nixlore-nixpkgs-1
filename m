From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sun, 19 Oct 2025 20:12:37 +0000
Message-ID: <421125.c3419924561@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3419924561
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For visibility: This was reverted in #453322, because of the issues mentioned above and in #453291.

I would like to summarize the 2 cases we hit:

* tools like nixpkgs-review, which ignore certain meta informations and which are willingly accessing meta even if it might be broken. They need to enable checkMeta=true as well to run into issues, which is turned off by default. We hit one package "thunderbird-bin", which did not evaluate properly and was fixed in the meantime: https://github.com/NixOS/nixpkgs/pull/453333
* tools which just want to get listed on search.nixos.org, like cplex, which do not provide a src and which are not buildable. They throw an exception, since the src is not available (needs override).: https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419536561

We should thank @wolfgangwalther taking care about CI, he outlined conditions how this change should get included for the brought audience next time: https://github.com/NixOS/nixpkgs/pull/453322#issuecomment-3419883677

I would like to hear @YorikSar, which gave his feedback and which encouraged me to move the logic into mkderivation and which offers the feature for everyone / languages, which was a bit too ambitious.

options which i see, to get this included into 25.11.:

option 1: go back to previous implementation https://github.com/NixOS/nixpkgs/commit/87977474f1802bb0a5dbc1e5ad60ce7f04624cc7 -1 commit, where we explicitly configure languages which are known to play by the rules. We lose general support with this - but we prevent issues which caused the need of the revert
option 2: feature-toggle the inheritance from drv.src.meta to drv.meta. People using SBOM tools can enable this on purpose. People can still benefit once they find drv.src with their SBOM analysis tool (doing recursive drv analysis from outside of nixpkgs - since they no longer need to guess)

everyone: WDYT?
