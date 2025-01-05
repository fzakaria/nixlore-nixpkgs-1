From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-24.11 iteration 2 - 2024-12-31
Date: Sun, 05 Jan 2025 05:26:40 +0000
Message-ID: <369690.c2571506861@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690#issuecomment-2571506861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `nodejs*` fails a test on x86_64-darwin  (all versions but only this single platform)
   ```
   ok 3609 pseudo-tty/test-set-raw-mode-reset
     ---
     duration_ms: 638.29000
     ...
    length differs.
   expect=0
   actual=4
   patterns:
   outlines:
   outline = speed 9600 baud;
   outline = min = 1; time = 0;
   outline = -brkint -icrnl ixany
   outline = -isig -icanon -iexten -echo -echok -echoctl
   not ok 3610 pseudo-tty/test-set-raw-mode-reset-signal
     ---
     duration_ms: 590.36000
     severity: fail
     stack: |-
       speed 9600 baud;
       min = 1; time = 0;
       -brkint -icrnl ixany
       -isig -icanon -iexten -echo -echok -echoctl
       
     ...
   ok 3611 pseudo-tty/test-stdin-write
   ```
   I haven't noticed any relevant nodejs changes to backport from `..staging`.
