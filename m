From: "pestctrl" <pestctrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libXrandr as build input for Emacs
Date: Mon, 16 Jun 2025 01:13:10 +0000
Message-ID: <417001.c2974842683@nixpkgs.nixlore.dev>
In-Reply-To: <417001@nixpkgs.nixlore.dev>
References: <417001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417001#issuecomment-2974842683
X-GitHub-Login: pestctrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corfu currently has some bugs, which I think are related to EXWM. The popup frame pops up in the complete wrong place. 

There's an advice function here that remedies this issue: https://github.com/emacs-exwm/exwm/issues/31#issuecomment-2029704237

The advice gets the position of the current monitor, and offsets the Corfu frame. However, without libXrandr, `(frame-monitor-attributes) `  won't give me the monitor's position (it sees multi-monitor as one big monitor, so offset is (0,0)), which required me to instead parse the output from xrandr. 

https://github.com/pestctrl/emacs-config/blob/0abeb2cbbf7d11d2f8ecc9cc17a171e1db630d7a/lisp/corfu-hack.el#L29
