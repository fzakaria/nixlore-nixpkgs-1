From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: update on 2024-04-12
Date: Sun, 31 Mar 2024 00:19:27 +0000
Message-ID: <294057.rc1545515551@nixpkgs.nixlore.dev>
In-Reply-To: <294057.patch.1c8e4a0700b4@nixpkgs.nixlore.dev>
References: <294057@nixpkgs.nixlore.dev> <294057.patch.1c8e4a0700b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294057#discussion_r1545515551
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -671,17 +677,19 @@ with prev;
>      propagatedBuildInputs = oa.propagatedBuildInputs ++ [ magic-enum sol2 ];

suggestion: magic-enum is no longer needed as a propagated build input.
To make sure the linking of tomlplusplus succeeds, we need to add it to the `nativeBuildInputs`.

question: Do you know why it fails with `tomlplusplus::tomlplusplus`?

```suggestion
    nativeBuildInputs = oa.nativeBuildInputs ++ [ tomlplusplus ];
    propagatedBuildInputs = oa.propagatedBuildInputs ++ [ sol2 ];
```
