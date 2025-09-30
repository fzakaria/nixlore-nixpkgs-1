From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/starship: doesn't put binary in PATH
Date: Tue, 30 Sep 2025 19:13:09 +0000
Message-ID: <380540.c3353473077@nixpkgs.nixlore.dev>
In-Reply-To: <380540@nixpkgs.nixlore.dev>
References: <380540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380540#issuecomment-3353473077
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I waffle on this in my own modules, too. The expectation in NixOS is that `programs.*.enable` adds the program to `environment.systemPackages`. If you want to _not_ do that, you could have an additional option, like `programs.starship.exposeBinary`[^1] that defaults to `true`.

[^1]: Could use a better name – and something that NixOS might adopt broadly for being able to filter things out of `PATH`. Maybe there’s already such a convention that I’m unaware of?
