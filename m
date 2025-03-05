From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.jaconv + python312Packages.macfsevents: fix data_files conflict
Date: Wed, 05 Mar 2025 08:53:23 +0000
Message-ID: <375046.c2700262307@nixpkgs.nixlore.dev>
In-Reply-To: <375046@nixpkgs.nixlore.dev>
References: <375046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375046#issuecomment-2700262307
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM.
> 
> I am not a darwin user so the last commit [6622fe2](https://github.com/NixOS/nixpkgs/commit/6622fe2ee092e43d996c1acca4acb4095a80221b) is a bit confusing for me. Can you explain?

Thanks for taking a look @Stunkymonkey! Concerning the last commit:

A few months back, the Darwin `stdenv` (which was/is quite special) got a big overhaul, allowing to eliminate a lot of Darwin-specific code that was required before. This is also described in the corresponding [section in the manual](https://nixos.org/manual/nixpkgs/stable/#sec-darwin). Specifically [this](https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks) explains that references to `darwin.apple_sdk.frameworks` are now simple stubs doing nothing and can be deleted. Thus, one can find quite a few such cleanup commits at the moment (e.g., ebb139f).
