From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: patch to support linux 6.8
Date: Mon, 25 Mar 2024 22:00:44 +0000
Message-ID: <297430.c2018994603@nixpkgs.nixlore.dev>
In-Reply-To: <297430@nixpkgs.nixlore.dev>
References: <297430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297430#issuecomment-2018994603
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds but at least on 6.7 it doesn't *work*. I have to use this to get the ddcci backlight device to show up.

```
echo 'ddcci 0x37' | sudo tee /sys/bus/i2c/devices/i2c-7/new_device
```

The comment by [Christoph Vigano (@cvigano)](https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/merge_requests/15#note_1828733901) on the PR seems like a likely culprit to me. The device can *work* but it isn't *detected*, so I have to force it manually. I haven't tested their suggested change of removing the `.class` line entirely.

EDIT: Removing the `.class` line didn't fix the issue either. I'll leave a comment on the ddcci MR.
