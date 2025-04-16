From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests.lomiri*: Optimise
Date: Wed, 16 Apr 2025 19:57:23 +0000
Message-ID: <398413.c2810619774@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413#issuecomment-2810619774
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine # X Error: 9: Bad Drawable
machine #   Request Major code: 14
machine #   ResourceID in failed request: 0x600567
machine #   Serial number of failed request: 206
machine # X Error: 3: Bad Window
machine #   Request Major code: 15
machine #   ResourceID in failed request: 0x600567
machine #   Serial number of failed request: 208
machine # xwininfo: error: Can't query window tree.
machine: output: calculator.ubports
Qt Selection Owner for lomiri-calculator-app
calculator.ubports
Qt Selection Owner for lomiri-calculator-app
YXTrayProxy
IceRootProxy
IceTopWin
IceEdge
Frame
TaskBarFrame
TaskBar
SystemTray
TrayPane
TaskPane
Test "lomiri calculator localisation works" failed with error: "command `xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'` failed (exit code 1)"
```

Feels like I'm discovering new depths of VM test unreliableness... :confused:

Addressing in #402032, included in this PR to test possible fix.
