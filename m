From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt6: 6.6.0 -> 6.6.1
Date: Mon, 27 Nov 2023 19:49:04 +0000
Message-ID: <270439.c1828497340@nixpkgs.nixlore.dev>
In-Reply-To: <270439@nixpkgs.nixlore.dev>
References: <270439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270439#issuecomment-1828497340
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try reverting https://github.com/qt/qtbase/commit/fc1549c01445bb9c99d3ba6de8fa9da230614e72.

Qt uses an availability check to conditionally call [`applicationSupportsSecureRestorableState`](https://developer.apple.com/documentation/appkit/nsapplicationdelegate/3762521-applicationsupportssecurerestora) only on macOS 12.0 or newer, but that imposes a 12.0 SDK requirement to compile it.
