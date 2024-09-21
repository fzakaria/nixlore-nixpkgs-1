From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seems that Sunshine is broken now
Date: Sat, 21 Sep 2024 11:49:15 +0000
Message-ID: <343479.c2365158121@nixpkgs.nixlore.dev>
In-Reply-To: <343479@nixpkgs.nixlore.dev>
References: <343479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343479#issuecomment-2365158121
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your above configuration you show that you used 
```
services.sunshine = {
  enable = true;
  autoStart = true;
  capSysAdmin = true;
  openFirewall = true;
};
```

remove the`capSysAdmin` line such that it becomes

```
services.sunshine = {
  enable = true;
  autoStart = true;
  openFirewall = true;
};
```
and see if you have different behavior.

I don't have an NVIDIA card anymore so it's difficult for me to test this setup -- I did use Plasma + xorg + NVIDIA for awhile and it generally worked fine, but thinking that I only needed `capSysAdmin` for KMS when using Wayland.
