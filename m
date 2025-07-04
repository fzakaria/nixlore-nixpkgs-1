From: "bravely-beep" <bravely-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.transmission: Service fails to launch
Date: Fri, 04 Jul 2025 08:41:30 +0000
Message-ID: <410761.c3035004448@nixpkgs.nixlore.dev>
In-Reply-To: <410761@nixpkgs.nixlore.dev>
References: <410761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410761#issuecomment-3035004448
X-GitHub-Login: bravely-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the cause. The `/var/lib/transmission/Downloads` and `.incomplete` directories cannot be symlinks, *even if they are unused* (by setting `services.transmission.settings.download-dir` and `incomplete-dir` to point elsewhere).
