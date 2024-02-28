From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime Error Bug in the unnethack Nixpkgs
Date: Wed, 28 Feb 2024 21:55:27 +0000
Message-ID: <292113.c1969985828@nixpkgs.nixlore.dev>
In-Reply-To: <292113@nixpkgs.nixlore.dev>
References: <292113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292113#issuecomment-1969985828
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's probably `fortify3` hardening. `gcc` build log even tells us that we have a few overruns:
```
display.c:1496:84: warning: '%s' directive writing up to 255 bytes into a region of size between 145 and 155 [-Wformat-overflow=]
 1496 |                 Sprintf(tmpbuf, "<span title=\"you\" class=\"nh_inv_%d nh_player\">%s</span>", color, html_c);
      |                                                                                    ^~                 ~~~~~~
```
I'll try to extract a backtrace to verify.
