From: "aria-dos" <aria-dos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running Squeekboard under SwayWM
Date: Tue, 05 Nov 2024 12:18:38 +0000
Message-ID: <353415.c2457023032@nixpkgs.nixlore.dev>
In-Reply-To: <353415@nixpkgs.nixlore.dev>
References: <353415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353415#issuecomment-2457023032
X-GitHub-Login: aria-dos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aah thank u! I was able to write up a small script to tie to a waybar button like this:
```nix
keyboard-toggle = pkgs.writeScriptBin "keyboard-toggle" ''
  visibility=$(busctl get-property --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 Visible)
  toggle=""
  
  if [ "$visibility" = "b false" ]; then
	  toggle="true"
  else
	  toggle="false"
  fi
  
  busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b $toggle
'';
```
However, now I'm running into the problem that the keyboard randomly disappears when switching windows to/from [foot](https://codeberg.org/dnkl/foot/). The same happens when I run the script from a .sh file.
