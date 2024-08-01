From: "thibautbenjamin" <thibautbenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Thu, 01 Aug 2024 22:16:26 +0000
Message-ID: <330379.c2264106863@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2264106863
X-GitHub-Login: thibautbenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I figured it out!
I use the nixos-hardware repo to get all the config stuff specific to my laptop, and until now I was accidentally using a a slightly different version (the one for the gen just after mine I think). It turns out, that this thing is setting an edid file, that's required for this other version, but messes up my system.

Now because of the issue that was preventing the edid files to load, it turns out that this wasn't a problem in the end, since the faulty edid file was simply not loaded. But fixing the issue had for me the side effect of now loading the faulty edid file, causing the issue on my end.

So in the end, I fixed the mistake in my config and now pull the right version of the hardware I have, and that solved the issue. I'll mark the issue as resolved.
