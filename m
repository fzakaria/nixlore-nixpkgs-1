From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Sat, 17 May 2025 07:22:45 +0000
Message-ID: <402079.c2888172248@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2888172248
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 issues, the first one that is originally mentioned in the issue, and the second one which is a regression. The first issue is fixed by the patch that is posted everywhere (33f6e1ea296cd20366ab94e666b03899a081af94.patch), and it is indeed a fix for the original issue.
The second issue is only related to test-set-raw-mode-reset-signal.js, which appears on darwin-x86_64 only from my investigation.

I guess we won't waste each other's time, those who want to find the cause just need to look at the hydra logs and everything will fall into place.

JFYI master was fixed, and it looks like it was fixed by the macOs version as @aduh95 mentioned. I doin't have proof to see this for sure, but from hydra logs the second problem was only for darwin-x86_64 for sure

https://github.com/user-attachments/assets/3171789c-951c-4e90-94d0-f73e1f685078

https://github.com/user-attachments/assets/fab09af1-2fef-45c0-8631-2724545aa47b

5 days ago only darwin-x86_64 is not working, but darwin-aarch64 was green

https://github.com/user-attachments/assets/087e2238-612d-421a-ba05-d5e5a355e9db

https://github.com/user-attachments/assets/f32d0bfa-89c5-4f86-96bc-1014dc85c5c0

If you look at Hydra 5 days ago https://hydra.nixos.org/eval/1815187?filter=nodejs_20
And try to compare the logs

The 33f6e1ea296cd20366ab94e666b03899a081af94.patch was applied for both builds, so the original problem was fixed in all cases, but the tty signaling issue is not.

I just want to clarify my investigation and describe why I answered this question in the above sentences.

The problem it seems to be fixed, so let's wait the release and backport to 24.11 ) Have a nice day everyone
