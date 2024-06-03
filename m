From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-workspace: wrapQtApp hook broke libexec/plasma-sourceenv.sh
Date: Mon, 03 Jun 2024 15:28:51 +0000
Message-ID: <316784.c2145513881@nixpkgs.nixlore.dev>
In-Reply-To: <316784@nixpkgs.nixlore.dev>
References: <316784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316784#issuecomment-2145513881
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And we don't even have a way to skip individual targets in wrapQtAppsHook...

Is this something we would want to have? 

I think the other way we can close this is to patch `startkde` so that it no longer runs the `.sh` through `/bin/sh`, but since `plasma-sourceenv.sh` seems to dump all environment variables to pass into the Plasma session I'm not sure keeping the script wrapped is a good idea.
