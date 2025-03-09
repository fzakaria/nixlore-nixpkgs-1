From: "hetraeus" <hetraeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: no window class name provided to `hyprland` window manager
Date: Sun, 09 Mar 2025 15:38:03 +0000
Message-ID: <306366.c2708920525@nixpkgs.nixlore.dev>
In-Reply-To: <306366@nixpkgs.nixlore.dev>
References: <306366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306366#issuecomment-2708920525
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone have a workaround of some sort for this? Sorry to bump!

I have a pcmanfm-qt process active to manage my desktop so I can filter by pid

`hyprctl dispatch focuswindow $(hyprctl clients -j | jq --argjson "qt_pid" "$(pgrep pcmanfm-qt)" '.[] | select (.pid==$qt_pid).address')`
