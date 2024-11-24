From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Sun, 24 Nov 2024 19:41:02 +0000
Message-ID: <357976.rc1855520775@nixpkgs.nixlore.dev>
In-Reply-To: <357976.rc1855443288@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.rc1855443288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1855520775
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix

A possible solution would be to just not hardcode any paths to the executables, and just assume they are on the PATH.
This way the path doesn't ever get outdated.

Still looking at https://github.com/Elleo/pied/blob/6fe5556c296e29d67108b6a9d9440415a57a783e/lib/templates.dart you can also see that `sox` (optional) and `paplay`/`aplay` are also needed for the script to function.

If we did this, the user will have to have `piper-tts`, `sox` and `pulseaudio`/`alsa-utils` on their PATH while using `speech-dispatcher`.
