From: "julian1" <julian1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Freecad: fix cursor.pcf font load crash
Date: Sun, 01 Jun 2025 20:14:13 +0000
Message-ID: <412903.c2927819789@nixpkgs.nixlore.dev>
In-Reply-To: <412903@nixpkgs.nixlore.dev>
References: <412903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412903#issuecomment-2927819789
X-GitHub-Login: julian1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cursor.pcf  is used for X11's mouse cursor. 
It should not be loaded by the app as a general purpose monospace font. 
Depending on the set of installed system fonts, other fonts may be loaded in priority and according to QTs font enumeration, and in the loop code of DlgSettingsEditor.cpp.
So the OS/windowing system/set of installed fonts will all factor in whether the bad behavior is triggered.
