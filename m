From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: migrate to by-name
Date: Sun, 24 Nov 2024 15:22:48 +0000
Message-ID: <358295.c2496062443@nixpkgs.nixlore.dev>
In-Reply-To: <358295@nixpkgs.nixlore.dev>
References: <358295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358295#issuecomment-2496062443
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this looks convoluted 

More or less, but I think we have some precedent on Nixpkgs. Emacs uses a similar style.

> and having both qt5 and qt6 as args looks odd.

I think this is not unusual in general. 
Many packages accept multiple GUI backends, and we put all of them as arguments.

> Why do we need to keep both qt5 and qt6 variants anyway ? would it be simpler to do this from all-packages.nix ?

`callPackage` is a bit temperamental.

https://github.com/NixOS/nixpkgs/pull/324199#issuecomment-2212422318

And I am trying to circumvent this.
