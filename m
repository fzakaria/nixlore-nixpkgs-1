From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Tue, 25 Mar 2025 14:46:15 +0000
Message-ID: <392426.c2751514905@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2751514905
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it’s all but one regression test and a couple non-regression tests.
```
correct-restore 100b zeros 3s
backup-regression default options 1s
  command: /nix/store/7sp2q6gq4px1z8ndabybvac3qjy2rcqx-qr-backup-1.1.4/bin/qr-backup --skip-checks - --backup-date 2022-09-22 --dpi 300 --compress --erasure-coding --filename file --instructions page --num-copies 1 --output - --page 500 600 --qr-version 10 --scale 5 --shuffle
  result: e08ce722ad6b6d0079a07672e21e1c25b4fae1c981d2f139003d3de7ffab51f2 != 4d2cd56bc5a890f2a87419ceec58d29cf9b576b14020ebbdabdd75597827add7
correct-restore default options 3s
backup-no-regression --no-compress 1s
correct-restore --no-compress 3s
backup-regression --dpi 1s
  command: /nix/store/7sp2q6gq4px1z8ndabybvac3qjy2rcqx-qr-backup-1.1.4/bin/qr-backup --skip-checks - --backup-date 2022-09-22 --dpi 50
  result: 0a1be4e2a2d147701509c0f43f407b9ddeb0cdf95d262fa8ee76713bcb7112d3 != 22e15a09b519d543c209286636c6faf52c5fc800bab611487d4a47a2a477160b
correct-restore --dpi 4s
failing-command --encrypt 1s
  CRITICAL: Conversion from PDF to TIF failed: -

failing-command --encrypt-print-passphrase 1s
  CRITICAL: Conversion from PDF to TIF failed: -
```
Time to manually inspect how the regression test is failing :/
