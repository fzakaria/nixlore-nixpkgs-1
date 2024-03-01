From: "rafameou" <rafameou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.oxygen: fix build
Date: Fri, 01 Mar 2024 12:21:24 +0000
Message-ID: <292377.c1973093994@nixpkgs.nixlore.dev>
In-Reply-To: <292377@nixpkgs.nixlore.dev>
References: <292377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292377#issuecomment-1973093994
X-GitHub-Login: rafameou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's still qt5 references leaking into the main output. Can you take a look at why?

We can force oxygen to compile only QT6 using `-DBUILD_QT5=OFF` should I do that instead and leave libsForQt5.oxygen for QT5 (I have not tested if KDE would recognize the QT5 package correctly)? In that case we would not even need the KF5's dependencies. Looking at Arch Linux's PKGBUILD, they compile oxygen 2 times, one with `-DBUILD_QT5=OFF` and one with `-DBUILD_QT6=OFF`, and separate it in 2 distinct packages (oxygen and oxygen5).
