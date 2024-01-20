From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Sat, 20 Jan 2024 10:02:05 +0000
Message-ID: <280279.c1902053902@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1902053902
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik I managed to fix the Darwin issue. The problem was that I symlinked a `*.so` file although on Darwin, these are called `*.dylib`. I now use a simple shell expansion. All checks of this PR pass now (at least for [dd8dcd0](https://github.com/NixOS/nixpkgs/pull/280279/commits/dd8dcd04d5880e95011be470b0e1069ab1dd1c4f); currently [35353ca](https://github.com/NixOS/nixpkgs/pull/280279/commits/35353caa69a000891b0cc9f6887f48d4802dc6cc) gets evaluated but I'm confident it will pass, too). Do you mind having another look? Once this is merged, I'd like to polish https://github.com/NixOS/nixpkgs/pull/281739.
