From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "electron_25: eol"
Date: Thu, 07 Dec 2023 12:52:19 +0000
Message-ID: <272658.c1845290090@nixpkgs.nixlore.dev>
In-Reply-To: <272658@nixpkgs.nixlore.dev>
References: <272658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272658#issuecomment-1845290090
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into the upstream issues.

> but since then we removed the chromium dev/beta variants. Can't hydra hold this extra package for a month longer?

The chromium dev/beta variants were never built by hydra, so removing these variants does not reduce load on hydra.

If you can get a confirmation from one of the people who are able to judge the Hydra capacity, and with the statement that the intention is not to keep around old electron releases around forever, I will retract my veto from adding back the source-built derivation for electron_25, however I still think using the electron 25 package (both bin and source) should throw at least an eval warning at users.

> Having to rely on binary packages because of that is not a resolution I want to accept.

I'm totally on the same side here as not wanting to have binary packages on my system was the original motivation for packaging electron from source. I just disagree on how this should be achieved in this specific case. In the best case, a NixOS+bitwarden user would use the ability to build Electron with their own patchsets to contribute a fix for the underlying issue, and make it possible to run bitwarden using the latest Electron versions.
