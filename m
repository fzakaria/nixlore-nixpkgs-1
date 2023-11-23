From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Thu, 23 Nov 2023 04:58:48 +0000
Message-ID: <269345.c1823822307@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1823822307
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far this seems to work, just got a Chromium build completed. Going to try an Electron app (Element Desktop) because that wasn't fixed for me either by the previous fix I don't think.

Sorta tangential note, is there a good way to detect this kind of condition, a `dlopen` that succeeds only because the library is already resident? If not, maybe it would be worth cooking up an `LD_PRELOAD` hook that tries to determine this condition: when `dlopen` succeeds with `RTLD_NOLOAD`, but the library searched for can't actually be found in `RPATH`/`LD_LIBRARY_PATH`/`RUNPATH`. That could potentially suss out issues like this earlier.
