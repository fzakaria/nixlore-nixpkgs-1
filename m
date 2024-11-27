From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Wed, 27 Nov 2024 04:52:18 +0000
Message-ID: <359214.c2502769473@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-2502769473
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out where this comes from: nixos-24.05 has v 2.4.4. I could repro the bug locally:
```
;;; Smoke tests: PASS
Unhandled SIMPLE-ERROR in thread #<SB-THREAD:THREAD tid=259 "main thread" RUNNING
                                    {7004AF0143}>:
  The assertion
  (EQUAL STRING "FEEFIE=foefum
")
  failed with STRING = "FEEFIE=foefum
__CF_USER_TEXT_ENCODING=0x15F:0:0
".
```
This is new; I'm certain github:nixos/nixpkgs/nixos-24.05#sbcl used to work fine. Not sure what changed, and why it doesn't show up on nixpkgs-unstable! @Uthar do you perhaps recognize this at all?
