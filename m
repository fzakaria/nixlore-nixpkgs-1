From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_classic{,_ttf,_image,_mixer}: drop
Date: Sun, 08 Jun 2025 07:05:58 +0000
Message-ID: <409013.c2953650110@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013#issuecomment-2953650110
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infra for deprecated packages is not super good: We can't put a warning in aliases.nix for SDL2_classic and then have SDL2_classic_mixer depend on SDL2_classic, as eval will fail.
There is no good way (that i know of) to make sure dependencies are not being mixed, short of just removing the discouraged package. These issues are not super discoverable.

Also, while SDL2_classic and sdl2-compat are intended to behave the same and recently were drop-in replacements for each other, we did start cleaning up the dependency tree around SDL (both dependencies and rev deps). This includes dropping the need to wrap programs to add zenity to $PATH for dialog boxes to work, that is now covered by sdl3 patching in an absolute path, for example. The more packages rely on this new (packaging) behavior, the harder it is to try and put SDL2_classic back into closures.

Lastly, these known incompatibilities are being worked on. One of the two issues you linked was opened by marcin-serwin because of pygame. I don't think it is entirely fair to use an issue that was opened by a person that enabled and approved this very PR to then claim the PR was a bad idea. We are well aware of these few remaining incompatibilities, and basically all of them are low-ish impact. Arguably, less buggy than legacy SDL. At least those issues are actively being fixed!!
