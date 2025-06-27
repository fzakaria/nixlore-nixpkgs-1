From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: assembly mode fails to open because PySide2 can't be found
Date: Fri, 27 Jun 2025 18:52:28 +0000
Message-ID: <420391.c3014075612@nixpkgs.nixlore.dev>
In-Reply-To: <420391@nixpkgs.nixlore.dev>
References: <420391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420391#issuecomment-3014075612
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh i suspect i know.... I recently removed the Qt5 version of freecad because it depended on pyside2 which is broken on python 3.13 and also very crusty, while upstream distributes qt6 on most of the official channels.

I suspect you had some piece of code cached in some state directory loading pyside2?
This would be very hard to prove/debug, but i suspect there was an unclean update because of caches...
