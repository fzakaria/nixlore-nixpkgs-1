From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 21:47:16 +0000
Message-ID: <337285.c2309006320@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2309006320
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the good news is that that scary `ESP32ROM.STUB_CODE` definition was present upstream (with some value; I didn’t check that the Base64 matches) [as late as v3.3.1](https://github.com/espressif/esptool/blob/v3.3.1/esptool.py). So I *think* it is hopefully just a compressed, minified version of an old `esptool.py`. But if we can just make it call out directly to our current Nixpkgs `esptool` and it works, that would be far preferable.
