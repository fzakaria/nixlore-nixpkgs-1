From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] espeak-ng: Pick mbrola voices from XDG_DATA_DIRS
Date: Sun, 07 Jul 2024 20:03:21 +0000
Message-ID: <325124.c2212554436@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124#issuecomment-2212554436
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit:** Never mind, we were changing the path in the old espeak-ng patch.

The previous location `mbrola/voices/$lang/$lang` will cause our patched espeak-ng to fail:

```
$ XDG_DATA_DIRS=(nix-build -A mbrola-voices --no-out-link)/share result/bin/espeak "Hello world!" -v mb-en1
Cannot find MBROLA voice file 'en1' in neither of paths:
 - $data_dir/mbrola/en1
 - $data_dir/mbrola/en1/en1
 - $data_dir/mbrola/voices/en1
for any data_dir in XDG_DATA_DIRS=/nix/store/56rks4dkfcy68z62crc25wnvarwhs5lv-mbrola-voices-0-unstable-2020-03-30/share
Please install necessary MBROLA voice!
mbrola: FATAL ERROR : cannot find file en1 !
mbrowrap error: mbrola exited with status 216
Error: Could not load the specified mbrola voice file.
Error: The specified espeak-ng voice does not exist.
```

Curiously, the same path worked just fine before we patched espeak-ng.
Even though it should not according to my understanding of the code – it expects `mbrola/voices/$lang` or `mbrola/$lang/$lang`.
