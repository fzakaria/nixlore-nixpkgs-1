From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Sun, 24 Nov 2024 18:01:44 +0000
Message-ID: <357976.rc1855504127@nixpkgs.nixlore.dev>
In-Reply-To: <357976.rc1855443288@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.rc1855443288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1855504127
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix

I tracked down some relevant lines

This is the part where it constructs the path to the piper executable.
https://github.com/Elleo/pied/blob/6fe5556c296e29d67108b6a9d9440415a57a783e/lib/voice_selector.dart#L363-L367
What I would do is replace `path.join(appDir.path, "piper", "piper"))` with the path to `piper-tts`'s `piper` executable.


This part is the checks whether to show the download prompt.
https://github.com/Elleo/pied/blob/6fe5556c296e29d67108b6a9d9440415a57a783e/lib/main.dart#L53-L62

I would just replace `piperDir.existsSync()` with `true` and be done with it, since we know that we have already patched in the path, like mentioned above.

If you need help creating the patch I can help.
