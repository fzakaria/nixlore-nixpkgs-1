From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Sun, 13 Oct 2024 22:45:28 +0000
Message-ID: <340215.c2409242211@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2409242211
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New auto-updater doesn't make sense for our purposes & might confuse users with it non-functionality on NixOS: https://github.com/shadps4-emu/shadPS4/issues/1368

Patch to neutralise it for now:

[0001-Disable-update-checking.patch.txt](https://github.com/user-attachments/files/17357353/0001-Disable-update-checking.patch.txt)

![image](https://github.com/user-attachments/assets/3c7aa5be-580e-443e-85f3-785c71c932cd)

(didn't wanna dig deeper into how to make Qt not get stuck on weirdly initiated windows on app shutdown, otherwise I'd make it throw a warning & immediately exit [here](https://github.com/shadps4-emu/shadPS4/blob/bd9f82df94847b4a5f3d2676ae938f064505c992/src/qt_gui/check_update.cpp#L41) instead of hijacking that dialogue)
