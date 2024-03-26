From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`TCLLIBPATH`_does_not_get_passed_to_git=E2=80=99s_gui_tools?= =?utf-8?q?_(gitk_&_git-gui).?=
Date: Tue, 26 Mar 2024 18:09:39 +0000
Message-ID: <296232.c2021151936@nixpkgs.nixlore.dev>
In-Reply-To: <296232@nixpkgs.nixlore.dev>
References: <296232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296232#issuecomment-2021151936
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i meant that the process of selecting and customizing themes should be handled outside of nixpkgs, not that themes can't be packages within nixpkgs.

you could try overriding gitFull to apply `wrapProgram --prefix TCLLIBPATH /* ... */` to git-gui in postFixup, maybe that would work? it should also result in a lot less rebuilds i think.
