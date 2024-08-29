From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Thu, 29 Aug 2024 16:07:14 +0000
Message-ID: <336401.c2318248682@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#issuecomment-2318248682
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can agree that it’s more of a SHOULD than a MUST. That said, in my experience the packages that actually needed patching (rather than just updating or undoing a pin) were almost universally ones that were pretty crusty and hadn’t seen any upstream activity in many years. (The exceptions were mostly packages that seemed to be moving away from using FFmpeg at all, or stuff like Qt WebEngine – though even there it was a symptom of WebEngine being based on an old Chromium and needing the FFmpeg 7 patches from Chromium upstream backporting.)

My assessment was that it would be questionable to add those packages that needed non‐trivial work in 2024. We couldn’t add a package that depends on versions of FFmpeg *older* than 4 without patching, but even with patching I think it would give us pause – do we really want to add something to the tree that it seems clear off the bat is not going to get any upstream maintenance to deal with any future issues? As a result it seemed unlikely to me that there’d be a compelling new source package that can’t support FFmpeg 6+, and that we shouldn’t add more baggage that will make it harder to drop the version when the lagging binary packages finally catch up.

I’m happy to reword the message if you think I could capture those nuances better, or discuss it further if there’s still disagreement.
