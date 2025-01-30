From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.qtmir: Increase Mir startup timeout to fix VM tests on weaker hardware
Date: Thu, 30 Jan 2025 15:28:39 +0000
Message-ID: <377247.c2624813298@nixpkgs.nixlore.dev>
In-Reply-To: <377247@nixpkgs.nixlore.dev>
References: <377247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377247#issuecomment-2624813298
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCR on my aarch64 hardware is at a point where it just doesn't work on elements inside of the session anymore. The only way I got it working again is to
- override the default wallpaper (though it seems to just turn the wallpaper solid-black without any error, haven't looked too deeply into this) and either
  - run the test interactively (I assume the smaller screen resolution makes it work there) or
  - `machine.sleep` for 1 whole minute and *then* start the `wait_for_text`, for every terminal-related OCR.

Don't know why these things matters to the OCR, and why this is only a problem on aarch64. I'll see if I can get rid of the sleeps by instead raising the font size, if not then I'll see what's the minimum amount of sleep-per-terminal-text required to get it working. Might as well raise the Mir startup timeout again & see if OfBorg can handle testing again at that point.

This is all not great, but I don't have infinite amounts of time to look into this rn…
