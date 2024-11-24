From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Sun, 24 Nov 2024 18:24:20 +0000
Message-ID: <357976.rc1855507842@nixpkgs.nixlore.dev>
In-Reply-To: <357976.rc1855443288@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.rc1855443288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1855507842
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix

Though, now that I look at it a bit more, the piper executable paths is only needed to generate a sound-dispatcher config file.
https://github.com/Elleo/pied/blob/6fe5556c296e29d67108b6a9d9440415a57a783e/lib/templates.dart#L4-L24

This config file will not be inside the nix store unfortunately, so this generated config file will get outdated once the hash of piper-tts updates...

Not sure what to do about this.
