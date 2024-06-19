From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 19 Jun 2024 10:35:25 +0000
Message-ID: <307068.c2178343433@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2178343433
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just quickly throwing in here that this new version of systemd ships with [a fix for systemd-vconsole-setup throwing fatal errors](https://github.com/systemd/systemd/commit/e9bdbb6bbcd4725171ca1fd0bb4fff83e5338acf); in case anyone else stumbles upon that service err'ing out with `Failed to lock /dev/console: Input/output error`, then it's most likely that you have a `console=` cmdline argument that points to the wrong device, however fixing that across a diverse fleet of machines may be annoying so at least this update should silence that and at least not cause a degraded system state.

(just throwing this in here so that people searching for the error message will actually find something)
