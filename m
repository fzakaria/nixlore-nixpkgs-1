From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canonicalize-jar: fix and refactor
Date: Sat, 06 Jan 2024 15:29:19 +0000
Message-ID: <278322.c1879729274@nixpkgs.nixlore.dev>
In-Reply-To: <278322@nixpkgs.nixlore.dev>
References: <278322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278322#issuecomment-1879729274
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I found a weird issue with the `7zz` solution:
it can't unpack [this jar](https://github.com/Vyxal/Vyxal/releases/download/v3.3.0/vyxal-3.3.0.jar)

with `unzip` there's a warning:
```
warning [vyxal-3.3.0.jar]:  209 extra bytes at beginning or within zipfile
  (attempting to process anyway)
```
because of this the `unzip` version of the hook will fail as well (non-zero exit code from unzip)

`fastjar` and `7zz` can't unpack it
`jar` and `unzip` can actually unpack it

after running `zip -F` or `zip -FF` on the archive the other ones could also open it

---

I'll change the current implementation over to `zip -F` with `unzip`
