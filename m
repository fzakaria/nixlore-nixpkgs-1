From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sun, 28 Jul 2024 09:40:57 +0000
Message-ID: <318226.c2254452690@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254452690
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, idk https://github.com/NixOS/nixpkgs/blob/55575065f591c8c000412c62bd612a10c9d571cc/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix#L16 looks wrong to me. cmake nor pkg-config should be in propogatedBuildInputs. and i don't feel like they should be propogated at all. do include files propogate a c compiler?

as for the discourse discussion. no idea. that makes no sense to me. cmake isn't building extra-cmake-modules in any module except for when creating the `extra-cmake-modules` so why would it need to be `depsBuildBuild-ing` anything. [TODO} lookup depsBuildBuild

> Moving cmake to propagatedNativeBuildInputs (assuming extra-cmake-modules always go to buildInputs) would hide this issue?

`extra-cmake-modules ` is in nativeBuildInputs from what i've seen, but you're correct, if `extra-cmake-modules` is still propagating cmake no downstream modules will need to get modified -- i guess i was thinking cmake should not get propogated at all.


will get back to the offset stuff...
