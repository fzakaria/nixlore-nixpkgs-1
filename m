From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefisettings: unstable-2024-02-20 -> 0-unstable-2024-03-26
Date: Wed, 27 Mar 2024 23:54:29 +0000
Message-ID: <299568.rc1542162036@nixpkgs.nixlore.dev>
In-Reply-To: <299568.patch.7eb422e7eef5@nixpkgs.nixlore.dev>
References: <299568@nixpkgs.nixlore.dev> <299568.patch.7eb422e7eef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299568#discussion_r1542162036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
> @@ -5,19 +5,24 @@
> [...]
>  
>    cargoHash = "sha256-FCQ/1E6SZyVOOAlpqyaDWEZx0y0Wk3Caosvr48VamAA=";
>  
> -  # Tests expect filesystem access to directories like /proc
> -  doCheck = false;
> +  checkFlags = [
> +    # Expects filesystem access to /proc
> +    "--skip=hii::efivarfs::tests::test_get_current_mount_flags_for_proc"

```suggestion
    "--skip=hii::efivarfs::tests::test_get_current_mount_flags_for_proc"
    "--skip=hii::efivarfs::tests::test_get_current_mount_flags_for_root"
```
