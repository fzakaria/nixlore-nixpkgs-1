From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Thu, 25 Jul 2024 20:33:34 +0000
Message-ID: <318226.rc1692081842@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692081842
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

> > If we set it in a hook like I proposed in https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689604322 then it’d work properly for nix develop derivation debugging too.

> That actually sounds convincing.

Oh this was maybe a bit of a jump.
With the patch+env variable approach we do change the behaviour for cmake devShells, when used with "impure (system) dependencies" for general development as opposed to "debugging nix derivations". What's in the scope of this issue is to change how cmake  discovers other nixpkgs libraries, not how cmake interprets CMAKE_PREFIX_PATH when the user tries to use impure/fhs libraries.

I don't think this is a shortcoming of the patch+env approach, but rather of mkShell or of how we design setup hooks (specifically, we don't give a thought to how they interact with devShells; side note: this also reflects in e.g. how our usage of `set -e` makes it cumbersome to run phases outside the sandbox)

(still thinking what actionable conclusion this entails)
