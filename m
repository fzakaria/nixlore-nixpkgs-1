From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: apple-color-emoji
Date: Thu, 07 May 2026 12:57:45 +0000
Message-ID: <261100.c4397296363@nixpkgs.nixlore.dev>
In-Reply-To: <261100@nixpkgs.nixlore.dev>
References: <261100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261100#issuecomment-4397296363
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a flake, so don't use a flake input 😉 Flake fetching has bad performance - it's done in eval therefore single-threaded like any other built-in fetcher. There's zero reason to make it a flake input. We even ban all built-in fetchers in nixpkgs.


EDIT:
I also see `inputs.nixpkgs.url = "github:nixos/nixpkgs";` - that is pointing at `master` branch, you don't want that as nothing will be properly tested or prebuilt.

"Option 2: Use the overlay directly" is also wrong, users should be using the overlay in the `nixpkgs.overlays` option modularly, not also creating _their own_ nixpkgs instance (that would now be 3(!) nixpkgs instances for a package that just fetches a ttf file...)
