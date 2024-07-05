From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove key management setting in wpa_cli examples
Date: Fri, 05 Jul 2024 07:41:09 +0000
Message-ID: <324757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324757
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When manually setting the key management, this will actually cause wifi to not connect if a different type is used by the access point.

WPA supplicant typically can detect the key management from the access point's broadcast, and not overriding it has a bigger chance of succeeding.

As a `wpa_cli` newbie, I just followed the instructions in the manual on the minimal install disk and they didn't work. I tried setting `key_mgmt` what was shown in the scan results, but `wpa_cli` barfed at the string (quoted or unquoted). Only when dropping the `set key_mgmt` line entirely, it worked. So I think this would provide a better help for people using the minimal install disk.

**NOTE:** IMO a better approach would be to provide something like `wicd-curses` or `nmtui` in the minimal installation disk instead, as they're a little bit more user-friendly than `wpa_cli`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324757
base-commit: 17ed894f2d27a8df13c091ef772028df0d3c0da8
