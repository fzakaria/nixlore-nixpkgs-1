From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Sun, 24 Nov 2024 12:49:56 +0000
Message-ID: <357976.rc1855443288@nixpkgs.nixlore.dev>
In-Reply-To: <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1855443288
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix

This program depends on piper which is downloaded at runtime. It would be better to avoid such behavior, and we also have already packaged `piper-tts`.

The related code is in https://github.com/Elleo/pied/blob/6fe5556c296e29d67108b6a9d9440415a57a783e/lib/main.dart#L45-L62.

You can try adding it to `extraWrapProgramArgs` first. If that doesn't work, wrap with some environment variables (`--suffix XDG_DATA_DIR : ...`?). If still doesn't work, patch the function.
