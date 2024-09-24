From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD: Option "services.iptsd.config.Touch" is called "Touchscreen" in v3
Date: Tue, 24 Sep 2024 15:16:08 +0000
Message-ID: <344002.c2371604188@nixpkgs.nixlore.dev>
In-Reply-To: <344002@nixpkgs.nixlore.dev>
References: <344002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344002#issuecomment-2371604188
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Observe that neither option is effective.

It's the other way around: 
```nix
services.iptsd.config.Touchscreen = {
  DisableOnStylus = true;
  DisableOnPalm = true;
};
```
This has no effect! Since the declaration of the default values comes first. That's where my confusion came from.

Is there a good way to avoid this? Maybe set those options at the end of the ini, instead of the beginning? I assume it is parsed top-down and re-declarations are ignored.
