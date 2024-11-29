From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki black screen start
Date: Fri, 29 Nov 2024 11:06:42 +0000
Message-ID: <357839.c2507587413@nixpkgs.nixlore.dev>
In-Reply-To: <357839@nixpkgs.nixlore.dev>
References: <357839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357839#issuecomment-2507587413
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the report!

I can't reproduce it on my machine, and based on "VULKAN: vkCreateImage failed" in the log, it seems like it could be graphics driver dependent.

I'm using wayland + the amdgpu drivers with no issues for what it's worth.

Would you mind trying the upstream debugging info from upstream [here](https://docs.ankiweb.net/platform/linux/display-issues.html)?

Specifically, try:

```
echo software > ~/.local/share/Anki2/gldriver6
```

and see if it runs after that.

If that doesn't work, mind also providing:

1. Desktop environment / compositor (i.e. `sway` or such)
2. Graphics driver / graphics card

I'm curious if anyone with similar hardware/drivers can repro it or not
