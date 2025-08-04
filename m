From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Mon, 04 Aug 2025 20:12:57 +0000
Message-ID: <422331.c3152204746@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3152204746
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to remove that behaviour from the keymap without doing the `dumpkeys| grep -v` dance that is suggested in that archlinux forum (or on stackoverflow, if you saw that too)?

Amazingly, ~that doesn't even fix the problem~ (see edit). I did this:
```
doas dumpkeys | grep --invert-match --extended-regexp "(Decr|Incr)_Console" | doas loadkeys
```
Then I made sure there are no Console keys mapped (following returned nothing):
```
doas dumpkeys | grep --extended-regexp "(Decr|Incr)_Console" 
```
But the issue still persisted and Alt+Right kicked me back into GDM.

EDIT: okay this is really weird. Even if I set the switch workspaces shortcut to anything else (Ctrl+H, Alt+L, ...), I **still** get kicked out into GDM whenever I change workspace via keyboard.

EDIT2: The problem where gnome was crashing any time I used the keyboard to switch workspaces on wayland was caused by nvidia drivers. I was using 580, it is fine on 575. It was also causing gnome-native applications like gnome settings or files to freeze on quit.
