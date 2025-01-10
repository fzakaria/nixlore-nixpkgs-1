From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Fri, 10 Jan 2025 05:02:33 +0000
Message-ID: <372034.c2581766915@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2581766915
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have to ensure that the false (or rather the \"don't care\" scenario) has lower priority than the true.

Yes. By using `mkIf` the false value gets lower priority; only if we should enable the module is the option set to true, else it's *not* set. This is in contrast to the current way, which will explicitly try to disable the wlr portal if the compositor doesn't require it (which causes the conflict).
