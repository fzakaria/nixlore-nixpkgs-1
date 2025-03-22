From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Sat, 22 Mar 2025 21:17:56 +0000
Message-ID: <387750.c2745768983@nixpkgs.nixlore.dev>
In-Reply-To: <387750@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#issuecomment-2745768983
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Moving over to: https://github.com/badabing2005/PixelFlasher/issues/288

Of course! And thank you for your response.

The idea was to attempt to set the platform tools path if one had not been previously been set by the user.

I had previously bodged this in by patching `config.py`:
```diff
- platform_tools_path =  None;
+ platform_tools_path = '/run/current-system/sw/bin/'
```
but perhaps a more civilized and generalized approach would be to do something like the following, upstream: [^1]
```python
if sys.platform in ["linux", "darwin"]:
    platform_tools_path = <something that runs `which adb` and extracts the folder where adb lives>
else:
    platform_tools_path = None
```
For example, in NixOS
```sh
$ which adb
/run/current-system/sw/bin/adb
```
[^1]: Note that I'm not a MacOS person, so I'm not 100% sure this makes sense for `darwin`.
