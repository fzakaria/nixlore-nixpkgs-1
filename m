From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_tpnote_1.24.2_=E2=86=92_1.24.3?=
Date: Fri, 21 Jun 2024 04:39:00 +0000
Message-ID: <321337.c2181985697@nixpkgs.nixlore.dev>
In-Reply-To: <321337@nixpkgs.nixlore.dev>
References: <321337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321337#issuecomment-2181985697
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick and dirty update this cannot build due to the following issue

```
error: rustc 1.78.0 is not supported by the following packages:
  bitstream-io@2.4.2 requires rustc 1.79
  ravif@0.11.7 requires rustc 1.79
```

Either we do a dependency downgrade for nixpkgs, or we push rustc from 1.78 -> 1.79, which is a pretty breaking change.

EDIT: Downgrading ravif from 0.11.7 -> 0.11.6 successfully builds the package. Further testing would be required to ensure functionality 100% works as expected.
