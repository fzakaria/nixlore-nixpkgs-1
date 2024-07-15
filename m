From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 15 Jul 2024 09:05:11 +0000
Message-ID: <327311.c2228023692@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2228023692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I checked `fakeroot` does LD_PRELOAD wrong on macOS. I needs to use `dyld_interpose` just like libredirect: https://github.com/NixOS/nixpkgs/blob/709f544df6f8391df5405ba3b5990bf6a891c270/pkgs/build-support/libredirect/libredirect.c#L25
