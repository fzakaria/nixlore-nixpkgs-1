From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnom: 0-unstable-2024-11-20 -> 0.3.0
Date: Fri, 28 Mar 2025 20:43:55 +0000
Message-ID: <394006.rc2019329609@nixpkgs.nixlore.dev>
In-Reply-To: <394006.patch.8b14e3d4b411@nixpkgs.nixlore.dev>
References: <394006@nixpkgs.nixlore.dev> <394006.patch.8b14e3d4b411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394006#discussion_r2019329609
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
> @@ -2,27 +2,31 @@
>    lib,
>    buildGoModule,
>    fetchFromGitHub,
> +  writeShellScript,
> +  nix-update,

Don't forget to update your inputs. The CI was failing because we didn't pass `nix-update-script`:

```suggestion
  nix-update-script,
```

PS: `writeShellScript` is unused, so we can remove it.
