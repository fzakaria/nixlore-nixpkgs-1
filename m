From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qutebrowser: reinit at 3.0.2
Date: Sun, 05 Nov 2023 14:01:21 +0000
Message-ID: <265364.c1793746424@nixpkgs.nixlore.dev>
In-Reply-To: <265364@nixpkgs.nixlore.dev>
References: <265364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265364#issuecomment-1793746424
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our qutebrowser package was vandalized by various commits, such as https://github.com/NixOS/nixpkgs/commit/c9cc3a2e3eb4661b49176e0c62afd097793c9626 and https://github.com/NixOS/nixpkgs/commit/ad0bbaf1d21f3b5da9c9cf68f0583d487c295782

Now this is getting ridiculous. I don't really understand how could anyone get so worked up on something so trivial, but please drop this.

As multiple persons have already told you, it didn't make sense to support the old backend active as it is both outdated (even basic web apps such as discourse refuse to work) and insecure. Also, having two variants of qutebrowser in the same expression made it more complicated and it was a hassle to maintain.

IIRC you want to keep Qt5 because Qt6 does not cross compile, right? I would tell you to work on fixing Qt6 instead, but I guess it's ok to keep a *copy* of the package with Qt pinned at Qt 5.15, like it's usually done for libraries like boost, etc. Downgrading the default package, however it's not an option.
Also, I think you should be maintaing this copy of the package, or at least add yourself to the qutebrowser maintainers.

Anyway, I don't understand the purpose of this PR considering that https://github.com/NixOS/nixpkgs/pull/251671 does exactly the same thing, sans the bit about the `qt5.` namespace. This, by the way, has always been used for collecting the Qt modules, so moving qutebrowser there doesn't make sense to me.
