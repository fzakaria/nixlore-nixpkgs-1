From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_boot/activation:_move_/run/booted-system_creati?= =?utf-8?q?on_into_actiovation_sc=E2=80=A6?=
Date: Sun, 10 Dec 2023 04:30:15 +0000
Message-ID: <265866.c1848855414@nixpkgs.nixlore.dev>
In-Reply-To: <265866@nixpkgs.nixlore.dev>
References: <265866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265866#issuecomment-1848855414
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Setting the symlink is a responsibility of stage 2, and not the activation script.
> 
> Why though? Shouldn't we do as much as late as possible to have the full environment already?

Partly Chesterton's fence, but also shouldn't `/run/booted-system` be set as early as possible, ie in stage 2? This step is part of setting up the environment rather than consuming it, so doing it asap seems best.
