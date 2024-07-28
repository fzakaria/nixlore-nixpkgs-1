From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sun, 28 Jul 2024 09:19:19 +0000
Message-ID: <318226.c2254422034@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254422034
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am not sure what the difference is. TBH those functions are just like -- magic happens and the buildInputs get passed in and whatever appropriate depsXXYY

Well I'm essentially reading ~~tea leaves~~ bash scripts here, but I think `pkgsXY` are kind of static and they are `X` and `Y` relative to the derivation being built, whereas `targetOffset` and `hostOffset` correspond to the current recursion level of `findInputs`... This is too complicated for me to reason about, but I was suspecting they're equivalent because the offset always stay within `-1 <= offset <= 1` and we don't really want the hook to run for cmake not at `host=-1`

> as for adding a guard to prevent the setup-hook.sh from running if in the build inputs. seems reasonable, would need to fix the 30 or so packages that aren't including cmake and getting it from extra-cmake-modules and fix any packages that are adding cmake to the buildInputs rather than nativeBuildInputs

Moving cmake to `propagatedNativeBuildInputs` (assuming `extra-cmake-modules` always go to `buildInputs`) would hide this issue?
