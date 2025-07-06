From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: fails to launch. module "gtk2" is not installed
Date: Sun, 06 Jul 2025 22:06:20 +0000
Message-ID: <423026.c3042856439@nixpkgs.nixlore.dev>
In-Reply-To: <423026@nixpkgs.nixlore.dev>
References: <423026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423026#issuecomment-3042856439
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! 

I have set 

```
qt.enable = true;
qt.platformTheme = "gtk2";
qt.style = "gtk2";
```

to get the same theme for QT as for GTK. Commenting it out solved the issue. So adding these lines to your config is an easy way to reproduce the issue at least.

But is it still a packaging or upstream issue? Or is the hack for configuring QT theme the same as GTK no longer supported in modern QT?
