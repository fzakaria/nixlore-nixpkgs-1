From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: workaround idle inhibit not working in Firefox
Date: Mon, 21 Oct 2024 12:16:08 +0000
Message-ID: <348792.c2426506499@nixpkgs.nixlore.dev>
In-Reply-To: <348792@nixpkgs.nixlore.dev>
References: <348792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348792#issuecomment-2426506499
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes idle inhibit work in Firefox like expected, e.g. the screen will not lock when playing a video. 
I don't consider it a hack like other workarounds that exist (no lock when audio is playing). 

After applying this PR, this can be tested by starting a video in a tab, switching to the terminal to enter the following command, then focus back to Firefox:
```
echo "mouse over a Firefox window!"; sleep 2; swaymsg -t get_tree | jq '.. | select(.type?) | select(.focused)'
```
