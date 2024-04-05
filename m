From: "iliana" <iliana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename confusable license attributes (`apsl20`, `lgpl2Only`, `lgpl2Plus`)
Date: Fri, 05 Apr 2024 19:51:25 +0000
Message-ID: <301908.c2040531190@nixpkgs.nixlore.dev>
In-Reply-To: <301908@nixpkgs.nixlore.dev>
References: <301908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301908#issuecomment-2040531190
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think moving to SPDX identifiers makes sense generally; I recently learned [Fedora has migrated most packages' `License:` fields to SPDX identifiers](https://fedoraproject.org/wiki/Changes/SPDX_Licenses_Phase_2). I have a handful of concerns about it:

1. There are some licenses in `lib/licenses.nix` that aren't in SPDX, and for some probably won't ever be accepted in SPDX (e.g. [`activision`, an Activision EULA](https://search.nixos.org/packages?channel=unstable&show=acc)). We can write, e.g. `LicenseRef-Activision-EULA` and still have them be valid SPDX identifiers. Or we can prefer those licenses are completely described in the individual packages.
2. A lot of widely-used identifiers have dots in them, necessitating the use of quoted attrs (e.g. `lib.licenses."LGPL-2.1-or-later"`). Not necessarily a technical issue but an aesthetic one. (Or, more cursed, we can also nest attrsets along those dots?)
3. Fixing the handful of confused APSL/LGPL2.0 entries is not nearly as widely impacting as moving to SPDX tree-wide (in presumably several stages as there's no sensible way to make changes tree-wide all at once). I don't have experience with backports to stable releases so I'm not sure how intrusive that would be, or if we would want to time these changes around release branching. Alternately we leave it up to maintainers to make changes (that will take time) and ensure deprecated identifiers aren't found in new packages (not reliable?).
