From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 19:26:17 +0000
Message-ID: <393359.c2767194217@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767194217
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plan is to bump Nix before the freeze month, which IIRC begins the 9th. As @tomberek said, we can bump individual reverse deps slower as need be to unsure the main bump moves quickly.

We don't want to do https://github.com/NixOS/nixpkgs/pull/393509. We are happy to do https://github.com/NixOS/nixpkgs/pull/394957. I don't view the split package as increasing risk at all --- the vast majority of the potential breakage is compile-time and run-time issues like missing man pages we've in fact already found. In fact, the isolation knowing that downstream things that only need certain libraries will longer depend on the other libraries should *help* us get more stable.
