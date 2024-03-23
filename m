From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`TCLLIBPATH`_does_not_get_passed_to_git=E2=80=99s_gui_tools?= =?utf-8?q?_(gitk_&_git-gui).?=
Date: Sat, 23 Mar 2024 16:57:15 +0000
Message-ID: <296232.c2016546827@nixpkgs.nixlore.dev>
In-Reply-To: <296232@nixpkgs.nixlore.dev>
References: <296232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296232#issuecomment-2016546827
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so environment hooks run at build time to make a package able to find its dependencies.  in the case of Tcl, since it finds its dependencies at runtime, this build time value is saved into the tcl programs via wrapping.

mkShell actually runs setup hooks (this is useful if you want to compile a program within the shell), so that's why that works.

environment hooks are run on all of a packages dependencies before it is built, so i think what you need to do is inject your theme as a dependency of gitFull using `override` (appending it to the list of `buildInputs`). 

unfortunately, i don't have experience with home-manager, so i can't tell you exactly how to do that.
