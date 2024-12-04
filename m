From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blendfarm: update to net8, apply upstream fixes
Date: Wed, 04 Dec 2024 07:42:15 +0000
Message-ID: <359357.rc1868863326@nixpkgs.nixlore.dev>
In-Reply-To: <359357.rc1863270245@nixpkgs.nixlore.dev>
References: <359357@nixpkgs.nixlore.dev> <359357.rc1863270245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359357#discussion_r1868863326
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blendfarm/package.nix b/pkgs/by-name/bl/blendfarm/package.nix
> @@ -54,6 +55,19 @@ buildDotnetModule rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/LogicReinc/LogicReinc.BlendFarm/commit/aecfb0a69f9e418158d4a09ec955e0c3f4d8f062.patch?full_index=1";
> +      hash = "sha256-GaIED/TuEa2BYNNfy+/auvLzj7J7HUo2QvUq+pYJPMc=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/LogicReinc/LogicReinc.BlendFarm/commit/6276136de0fc567d3a2cc2ecff6effc27688d1a4.patch?full_index=1";
> +      hash = "sha256-F4XW79fAMmdmDpUC0Ktt1YRpzUuMcRQp+48ryZFkSi4=";
> +    })

Sorry for not being clear about that:

> Patches already merged upstream or published elsewhere should be retrieved using fetchpatch.

> ...

> Otherwise, you can add a .patch file to the nixpkgs repository. In the interest of keeping our maintenance burden and the size of nixpkgs to a minimum, only do this for patches that are unique to nixpkgs or that **have been proposed upstream but are not merged yet**, cannot be easily fetched or have a high chance to disappear in the future due to unstable or unreliable URLs. The latter avoids link rot when the upstream abandons, squashes or rebases their change, in which case the commit may get garbage-collected.
