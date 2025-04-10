From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_jujutsu_0.23.0_=E2=86=92_0.27.0?=
Date: Thu, 10 Apr 2025 11:39:40 +0000
Message-ID: <394264.c2792458859@nixpkgs.nixlore.dev>
In-Reply-To: <394264@nixpkgs.nixlore.dev>
References: <394264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394264#issuecomment-2792458859
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s listed under “Here are some examples of backwards-compatible changes that are okay to backport”, but Jujutsu is 0.x and does not generally maintain backwards compatibility. Sometimes we do make a judgement call to backport incompatible security fixes, but the only explicit carve‐out in the guidelines is for security‐critical applications like browsers which have a huge attack surface and constantly couple breaking changes with critical security fixes. I marked it as `knownVulnerabilities` instead.

In general I think that nobody using Jujutsu should be using the version from stable, since it’s still very much in flux, and I’m a little embarrassed – as someone involved in the upstream project – about the impression someone using a 6‐month old version will be getting. Users would probably be happier overall if we updated the version in stable regularly. But it would go against the whole idea of “stable is the bugs you know rather than the breaking changes you don’t”. Perhaps we should add criteria for pre‐1.0 projects that are mostly user‐facing rather than things used in infrastructure.
