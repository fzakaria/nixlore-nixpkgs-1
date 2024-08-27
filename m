From: "iamtoaster" <iamtoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender crash when using EEVEE renderer
Date: Tue, 27 Aug 2024 14:11:24 +0000
Message-ID: <337683.c2312686654@nixpkgs.nixlore.dev>
In-Reply-To: <337683@nixpkgs.nixlore.dev>
References: <337683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337683#issuecomment-2312686654
X-GitHub-Login: iamtoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Does only preview crash, or does rendering also crash?
Yes, rendering also crashes, but only if EEVEE is selected as the renderer (Cycles works fine)
>     * Try starting with `blender --factory-startup` (will ignore user config).
This... Fixed the issue. Which is rether interesting seeing as my blender config has minimal changes compared to factory one, in fact, it is just the addons I use, CUDA and the statistics on the status bar. Is there a way to run a diff between stock settings and my settings?

I tried disabling all enabled addons, and the crash still happened.

>     * Try rebooting if you haven’t since last nixpkgs update to rule out driver mismatch issues.
Did not help.

>     * “Failed to load cached shader binary” seems suspect, but reading the source it deletes the file that failed to load. It might be a symptom rather than a cause, though, or just unrelated.
The crash happens when the UI says in the top left "Compiling EEVEE Engine Shaders"

In conclusion, I think the issue is not with nixpkgs but rather upstream. I will remake my config from scratch, hopefully everything will be fine this time. I will also be closing this issue, thank you for the help.
