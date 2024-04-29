From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Mon, 29 Apr 2024 05:22:41 +0000
Message-ID: <306010.c2081909622@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2081909622
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ideal scenario would be google-chrome independent of chromium versions.

It would allow detecting regressions like this, which obviously can't be solved with a patch (this is a prebuilt binary). The release can be pinned to the unaffected version and not be updated until there is a upstream release with the fix.

As a side effect of #305145, the affected google-chrome release have already reached the "stable-23.11" release.

@emilylange IMHO, it should be decoupled before the 24.05 release, else we may see similar situations in the foreseeable future.

Note: this bug has not yet been fixed on stable `124.0.6367.91`. The fix appears to have been landed in beta `125.0.6422.14`.
