From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-utils: init at 3.1.1
Date: Thu, 24 Apr 2025 12:09:44 +0000
Message-ID: <401219.rc2058238203@nixpkgs.nixlore.dev>
In-Reply-To: <401219.patch.b9e4c667fd4f@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev> <401219.patch.b9e4c667fd4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219#discussion_r2058238203
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    gz-cmake
> +    spdlog
> +  ];
> +
> +  meta = {
> +    description = "General purpose utility classes and functions for the Gazebo libraries";
> +    homepage = "${core_address}gazebosim.org/home";
> +    changelog = "${core_address}github.com/gazebosim/${finalAttrs.pname}/blob/${tag_version}/Changelog.md";

I believe using `finalAttrs.pname` like this is a violation of https://github.com/NixOS/nixpkgs/issues/277994: 
> things like GitHub's repo and other source origins are not identical to pname
> Just because two things have the same value, we should not treat them as if they are somehow connected

This value should be hardcoded instead as `gz-utils`.
