From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: Fix builds on non-NixOS systems (single-user install)
Date: Mon, 01 Jan 2024 17:30:15 +0000
Message-ID: <278099.rc1439062739@nixpkgs.nixlore.dev>
In-Reply-To: <278099.rc1439060857@nixpkgs.nixlore.dev>
References: <278099@nixpkgs.nixlore.dev> <278099.rc1439060857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278099#discussion_r1439062739
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -63,6 +63,13 @@ stdenv.mkDerivation rec {
>      ]))
>    ];
>  
> +  # Tests run in fakeroot for non-root users
> +  preCheck = ''
> +    if [ "$(id -u)" != "0" ]; then

Thanks for such a speedy review!

> Alsop lease follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) when naming your commits.

Apologies, I believe it now follows the convention!

> Does this break things if we set this variable always? Otherwise people on just nixos cannot know, if it continue to works on other platforms.

I haven't thought about this change too much, I'm just reverting it back to how it was before https://github.com/NixOS/nixpkgs/commit/3ca33e5ef4f8c3e24013905cf741330c9ace3a6c#diff-6e5cbf6c584d88a4b8326fc03daf8650866eed33b1651b38ab379da599f57109L72-L77.
