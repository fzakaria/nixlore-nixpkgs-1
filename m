From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turso-cli: 0.85.3 -> 0.86.3
Date: Wed, 18 Oct 2023 13:26:27 +0000
Message-ID: <261729.c1768459188@nixpkgs.nixlore.dev>
In-Reply-To: <261729@nixpkgs.nixlore.dev>
References: <261729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261729#issuecomment-1768459188
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, progress on this is on [this thread on their discord](https://canary.discord.com/channels/933071162680958986/1163943641874694214)

TL;DR:

- The problem is really on our derivation.
- I checked out a commit from two months ago and login was working fine (other things were not because old version)
- I bisected to find out when it started breaking, it was on f0a8d6145eb704e46c5bf48edaab719e527bb47c, from my PR #257627. At that point, everything works _except_ logging in, which I forgot to test at the time because I was already logged in.
- Testing each change individually, enabling the `prod` build tag is what makes the login break. AFAICT that build tag is used only to embed the version instead of using a hard-coded `"dev"` value.

---

I have no idea _why_ enabling the `prod` build tag breaks. It does not seem to be just because of embedding since there are other filed that get embedded even on dev build, but then it works fine.

Following the suggestion @kashw2 made from the beginning (https://github.com/NixOS/nixpkgs/pull/257627#discussion_r1339228065) works. I was against it because I though the build tag would be used elsewhere. It isn't, but it could be.

Also, my point [here](https://github.com/NixOS/nixpkgs/pull/257627#discussion_r1340651046) about `-X` ldflag not working for unexported variable is wrong, I don't know why it failed when I tested, probably I did something else incorrectly.
