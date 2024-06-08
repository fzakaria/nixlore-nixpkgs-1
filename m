From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdcm with Swig update to 4.2.1
Date: Sat, 08 Jun 2024 05:30:53 +0000
Message-ID: <287880.c2155818675@nixpkgs.nixlore.dev>
In-Reply-To: <287880@nixpkgs.nixlore.dev>
References: <287880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287880#issuecomment-2155818675
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I checked that the recent `gdcm` bump to `3.0.24` didn't fix this, and neither does setting `GDCM_USE_SYSTEM_UUID=OFF` (purely a guess). Seems likely the UID module isn't being wrapped for some reason - observe that `TestWrapPython` is already disabled because 3 classes don't get wrapped, but UID generation seems more important than these other modules, so I would be hesitant to simply disable this test.

One possibility is downgrading gdcm swig to swig3, which works, although it's a bit unfortunate since there is not much use of swig3 in tree.
