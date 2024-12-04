From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 02:48:01 +0000
Message-ID: <361573.c2516052586@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2516052586
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is over the top. A trace warning that the combination is fragile in certain circumstances is fine, making people set an option that they'll behave well borders on bad parenting practices.

Without the option, though, there’s no way to turn off the warning (and it is just a warning) (and that’s all the option really does: disable the warning). Unless I’m missing something.

I do think there is a bit much duplication of the documentation of “no really, you probably don’t want to do this”, and the language a bit strong, where we only need to nudge.

---

In general I’m in favor of nudges away from non-LTS Kernels with ZFS (shouldn’t be surprising to many). Others seem to not like this, though. I wonder if it’s simpler to just add a warning or trace (including perhaps reference to docs) when the existing `broken = false` gets triggered, so that at least when it *does* break, then folks are pointed to why rather than simply a generic “it’s broken” that gives not-so-great advice for the situation. That doesn’t nudge away from getting into that state earlier, but does at least provide context when in it (and also no need for options to suppress it).

I do agree that old Kernels getting marked insecure for a short time would be nice for folks that want that trade-off.
