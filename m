From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg session fails to launch, probably due to mesa 24.2.1 -> 24.2.2 update
Date: Sun, 22 Sep 2024 08:57:21 +0000
Message-ID: <342763.c2366180375@nixpkgs.nixlore.dev>
In-Reply-To: <342763@nixpkgs.nixlore.dev>
References: <342763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342763#issuecomment-2366180375
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case do as @vcunat suggested and revert the mesa update. This will cause quite a lot of rebuilds, so I'd recommend you keep your closure as minimal as possible in this and e.g. remove all of your systemPackages, disable any optional desktop component that is not strictly necessary; basically strip your config down to the minimal config where you can still reproduce the bug and then rebuild your system with the mesa update reverted.

Though tbh, this smells like an upstream Mesa bug.
