From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 0.7.0 -> 6.0.0, add lts
Date: Sat, 06 Apr 2024 14:07:16 +0000
Message-ID: <301712.rc1554617677@nixpkgs.nixlore.dev>
In-Reply-To: <301712.rc1553760541@nixpkgs.nixlore.dev>
References: <301712@nixpkgs.nixlore.dev> <301712.rc1553760541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301712#discussion_r1554617677
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -109,7 +109,7 @@ in
>          {command}`incus` command line tool, among others.
>        '';
>  
> -      package = lib.mkPackageOption pkgs "incus" { };

I just tried to add a warning, but I can't find a good way to add a warning if this is unset for `system.stateVersion < "24.05"` while also allowing users to dismiss this warning by explicitly setting `virtualisation.incus.package`. In theory we could add another option that they set, but that's an awkward UX.

I see there are two options then:
1. Fail evaluation if it's unset and they are <24.05. This isn't a great experience either since anybody upgrading or converting an older system will have to set this.
2. Just default everyone to `incus-lts`. Some unstable users may want to track the more frequent releases.

I'm back to the opinion of changing the default to LTS and just updating the release notes accordingly. If you have a solution for providing a warning, that won't fail eval, and can be easily cleared by setting `package`, I'd be open to reassessing.

I want LTS to be the default moving forward though, given that we may not be backporting the non-LTS releases to stable. I am even considering putting a warn on the non-LTS packages in stable encouraging users to use LTS.
