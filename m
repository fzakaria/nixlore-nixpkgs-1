From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: add patch for aiorpcx 0.24 compatibility
Date: Sun, 09 Feb 2025 20:23:30 +0000
Message-ID: <380708.c2646570861@nixpkgs.nixlore.dev>
In-Reply-To: <380708@nixpkgs.nixlore.dev>
References: <380708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380708#issuecomment-2646570861
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that the `requirements.txt` file in `contrib` directory does not affect the functionality of `electrum`, so I suggest to still simply exclude that file from the patch. Alternatively we could include our own patch.

It is opened from setup.py to install dependencies.

I suggest you just drop the `fetchpatch` and use substituteInPlace to update `./contrib/requirements/requirements.txt` and `electrum/electrum`. While you are at it, I suggest to replace `--replace` with `--replace` in every call of `substituteInPlace`
