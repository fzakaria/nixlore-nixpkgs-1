From: "mahmoudk1000" <mahmoudk1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin: Qt fatal: Cannot mix incompatible Qt library (6.6.2) with this library (6.6.1)
Date: Mon, 25 Mar 2024 17:28:52 +0000
Message-ID: <298187.c2018531101@nixpkgs.nixlore.dev>
In-Reply-To: <298187@nixpkgs.nixlore.dev>
References: <298187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298187#issuecomment-2018531101
X-GitHub-Login: mahmoudk1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok I think I found the culprit. I ran `anki-bin` under plasma6 and got the same incompatible QT library error as the OP. Then installed and booted into Pantheon instead where it runs fine. So seems to be plasma6 specific.
> 
> Forgot to mention that I'm running on X.org with i3

I ran into it after updating my system to the latest nixpkgs, despite I don't run Plasma as well.


> if the bin variant is vendoring qt6, then we probably need to unset some envs otherwise things will often break.

You were correct. Following your comment, I managed to fix it by unset `QT_PLUGIN_PATH`  under `profile` arguments.
Is there any further envs, that you recommend unsetting to prevent future breaks?

Thanks!
