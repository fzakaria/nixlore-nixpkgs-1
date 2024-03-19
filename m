From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_request:_kando_=F0=9F=A5=A7_The_Cross-Platform_Pie_?= =?utf-8?q?Menu.?=
Date: Tue, 19 Mar 2024 22:26:28 +0000
Message-ID: <297267.c2008263777@nixpkgs.nixlore.dev>
In-Reply-To: <297267@nixpkgs.nixlore.dev>
References: <297267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297267#issuecomment-2008263777
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging this from source seems a bit difficult at the moment:
- The project uses `electron-forge` for building electron apps, which uses `electron-packager` as a build back-end, which is very annoying to work with.
  - There are no packages ATM in nixpkgs, which use it, however I have a pending PR https://github.com/NixOS/nixpkgs/pull/250627, which actually uses it
  - Here are the package subcommand docs: https://electron.github.io/packager/main/interfaces/Options.html
- The app uses `cmake-js` which tries to fetch some node-api related files from the network, which we can't do. This is probably an issue with `cmake-js`, and I haven't been able to figure out how to work around this.

The latter made me give up on packaging it from source.
