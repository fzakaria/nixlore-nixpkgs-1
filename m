From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird Font Rendering Issues after updating to NixOS 24.05
Date: Mon, 15 Jul 2024 22:27:28 +0000
Message-ID: <319527.c2229541492@nixpkgs.nixlore.dev>
In-Reply-To: <319527@nixpkgs.nixlore.dev>
References: <319527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319527#issuecomment-2229541492
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this issue by adding the following to my configuration:
```
environment.variables = {
    GSK_RENDERER = "gl";
};
```
I found the hint in the following post:
https://bbs.archlinux.org/viewtopic.php?id=294177

_...If you are using GTK on very old hardware, you may be better off with the old GL renderer, since it makes fewer demands on the GPU..._

Seems this is related to my old CPU: `Intel i7-3770S`
