From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Thu, 05 Dec 2024 03:22:36 +0000
Message-ID: <342082.c2519004792@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2519004792
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too am experiencing this issue. I recently started using 24.11, had it on a live boot USB, installed it on two external drives. Only one drive has this issue:

```
[   60.579767] stage-1-init: [Thu Dec  5 03:06:34 UTC 2024] File descriptor 8 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/h589ijany4qzn4l1hk14lccrmgivqfzl-extra-utils/bin/ash
[   60.580419] stage-1-init: [Thu Dec  5 03:06:34 UTC 2024] File descriptor 9 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/h589ijany4qzn4l1hk14lccrmgivqfzl-extra-utils/bin/ash
```

The other drive seems to be working perfectly fine. Both were luks encrypted.

To save my self time, I'll just wipe the disk and install from a clean slate.
