From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Thu, 08 May 2025 09:23:03 +0000
Message-ID: <404758.c2862363002@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2862363002
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried switching because nix was yelling at me for it and promptly ran into this issue.

Can you post your full locale configuration? It shouldn't warn you unless your `supportedLocales` is missing some locales that you configured elsewhere.

> The "magic" that's trying to "fix" locale names should really be deleted entirely, and the sooner it happens, the better.

I'd agree that less magic is probably better in the long run, though it's gonna be a pretty big breaking change. One challenge to this is that locale environment variables don't have a `/UTF-8` suffix, for some reason. Maybe someone more familiar can weigh in on this?
