From: "jamesandariese" <jamesandariese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysinit-reactivation.target takes ages on `nixos rebuild`
Date: Thu, 18 Jul 2024 19:41:19 +0000
Message-ID: <313696.c2237397397@nixpkgs.nixlore.dev>
In-Reply-To: <313696@nixpkgs.nixlore.dev>
References: <313696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313696#issuecomment-2237397397
X-GitHub-Login: jamesandariese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that for me, it was timing out waiting for credentials.  `htop` in tree mode made that easy enough to find but not really why it's happening.
![image](https://github.com/user-attachments/assets/a31d92e9-2423-4936-920f-26fee5936f2c)

Still though, it's a foot hold.  When I went to the actual computer to see its screen and hopefully a message about what was waiting for a password, I saw timeouts waiting for the TPM.  I had figured I'd probably see a LUKS prompt, not a device timeout, but this made a lot more sense since I had been investigating a TPM issue the previous day.

`services.tcsd.enable = false;` fixed it for me.  It was ultimately caused by that system having a newly broken TPM so it suddenly started having this problem.  

Unfortunately, I only realized the TPM connection after seeing physical console output because it happened to filter it perfectly to highlight the `dev-tpm0.device` failures.  It _also_ wasn't appearing in `systemctl status` which led me to the conclusion that all services that were enabled and attempted-started were non-failed after activation.  The conclusion now, of course, is that I have an incomplete understanding of `systemctl status` and have some man pages to read.  ~~I couldn't come up with a command that made it clear that `dev-tpm0.device` was failed without knowing it was `dev-tpm0.device` (not even `systemctl status 'dev-tpm*.device'` -- it's gotta be `dev-tpm0.device` to find it afaict) but simply looking at `journalctl -ef` while activating highlights the problem just fine ("`Timed out waiting for device /dev/tpm0.`"), so that's my plan for now if this ever pops up again.  Just watch the logs and activate twice if it's too spammy the first time.~~

Anything timing out would cause this, though if it's not a dependent _device_, it will likely show up more visibly in the various unit lists.

EDIT: I read things.  Here's how I can find just the failed device (and perhaps see if this is what's slowing down sysinit-reactivation.target):

```
systemctl list-units --all '*.device' |grep dead
  dev-tpm0.device                        loaded inactive dead    /dev/tpm0
```
