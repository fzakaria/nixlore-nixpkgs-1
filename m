From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sun, 19 Nov 2023 09:48:25 +0000
Message-ID: <263404.c1817803755@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1817803755
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be noted that despite the various `firefox.enableXXX` options being deprecated we still would need such an option for firefoxpwa as it needs to be both in the plugins directory and in `PATH`

Agreed, I think the way to go is:
```nativeMessagingHosts.packages = [ pkgs.firefoxpwa ];```
and
```environment.systemPackages = [ pkgs.firefoxpwa ];```

For Home Manager I am unsure the Firefox module was changed to match Nixpkgs'.
