From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Thu, 23 Nov 2023 12:44:16 +0000
Message-ID: <269345.c1824369985@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1824369985
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That could potentially suss out issues like this earlier.

I mean I actually confirmed that was what was happening via `ltrace -e dlopen` and seeing the returned address from a working chromium version, which basically does similar hooking on `dlopen` (this was also how I realized the `dlopen` from the chromium exe was only indirectly what was failing, since `libGLESv2.so` is the one that couldn't load `libEGL.so.1`, which is what initially led to my RPATH-not-being-followed confusion)

Sure enough when I compared the ld loads of working and non-working chromium, libEGL was getting pulled in by libcairo early on in the working one but not the non-working one
