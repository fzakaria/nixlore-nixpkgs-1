From: "imrejonk" <imrejonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Sun, 18 Feb 2024 16:21:46 +0000
Message-ID: <288641.c1951375703@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-1951375703
X-GitHub-Login: imrejonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I've found out so far. I cannot reproduce this bug on my laptop (which has Intel graphics capabilities, unlike my desktop). I also tried exporting the "blank" report on my desktop to HTML and opened it in my web browser, which worked just fine. Same with the PDF export option. I should probably have tried this before claiming that GnuCash reports were "completely broken". Sorry about that.

My desktop has an nvidia GeForce GTX 980 TI graphics card for which I have the nvidia driver installed like so:
```
services.xserver.videoDrivers = [ "nvidia" ];
```
Commenting this line out, rebuilding and rebooting also makes the reports render in GnuCash again, under the open source 'nouveau' driver. I also discovered that downgrading the nvidia driver version fixes the reports rendering issue:
```
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_390;
```
Instead of `legacy_390` there's also `production` and `legacy_470` available, but these did not have the desired effect. There's also `legacy_340` but this one does not support my graphics card.

So now I have identified three workarounds:

1. Setting the `WEBKIT_DISABLE_COMPOSITING_MODE=1` environment variable.
2. Disabling the nvidia driver.
3. Downgrading the nvidia driver to version 390. This is probably the worst option because the 390 channel is no longer supported by nvidia and I'm afraid the display server is therefore exposed to known vulnerabilities and other bugs that won't be fixed.

I also have modesetting, OpenGL and accelerated OpenGL rendering through the Direct Rendering Interface (DRI) enabled in my configuration.nix. Disabling modesetting or OpenGL results in a blank screen or failure to start my desktop environment (Xfce) respectively. Disabling DRI doesn't fix the issue.

I should say that I only recently installed NixOS on my desktop, I was running Debian 12 before, with the proprietary nvidia drivers (version 525.147.05) on Xorg, and GnuCash reporting worked just fine there.

I've found an (old, but still open) WebKitGTK issue that appears to be related: https://bugs.webkit.org/show_bug.cgi?id=180739
Which links to this old nixpkgs issue, also still open: https://github.com/NixOS/nixpkgs/issues/32580

As I don't think this is a gnucash Nix packaging error, I think this issue can best be closed.

@nevivurn what do you think. Should I just post about this in the WebKitGTK Bugzilla and WebKitGTK nixpkgs issue linked above and call it a day? Do you have an idea why this issue would not occur on Debian 12?

Thanks!
