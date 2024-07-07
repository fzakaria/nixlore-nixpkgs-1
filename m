From: "stefan-wltr" <stefan-wltr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kmail "Unable to obtain agent type ''."
Date: Sun, 07 Jul 2024 12:43:34 +0000
Message-ID: <319785.c2212437648@nixpkgs.nixlore.dev>
In-Reply-To: <319785@nixpkgs.nixlore.dev>
References: <319785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319785#issuecomment-2212437648
X-GitHub-Login: stefan-wltr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same errors (with only kmail and kmail-account-wizard installed). Using GDB, I could find out that one of the

> org.kde.pim.akonadicore: "Unable to obtain agent type ''."

errors originates from [this line](https://github.com/KDE/akonadi/blob/99ebd2e824d89b76478aa8c73916877abd5f9433/src/core/jobs/specialcollectionshelperjobs.cpp#L284), which is reached with `mDefaultResourceType` equal to `"akonadi_maildir_resource"`. This looks up `"akonadi_maildir_resource"` in a map, doesn't find it there, and returns the default (invalid) `AgentType`. (The map has 7 elements at the time.)

Don't know what that means, though.
