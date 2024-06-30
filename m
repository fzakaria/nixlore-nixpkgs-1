From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _389-ds-base: apply patches for CVE-2024-2199 and CVE-2024-3657
Date: Sun, 30 Jun 2024 19:12:20 +0000
Message-ID: <321990.rc1660236428@nixpkgs.nixlore.dev>
In-Reply-To: <321990.patch.f9c1615cf3eb@nixpkgs.nixlore.dev>
References: <321990@nixpkgs.nixlore.dev> <321990.patch.f9c1615cf3eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321990#discussion_r1660236428
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
> @@ -53,6 +53,16 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/389ds/389-ds-base/commit/1fe029c495cc9f069c989cfbb09d449a078c56e2.patch";
>        hash = "sha256-b0HSaDjuEUKERIXKg8np+lZDdZNmrCTAXybJzF+0hq0=";
>      })
> +    (fetchpatch {
> +      name = "CVE-2024-2199.patch";
> +      url = "https://git.rockylinux.org/staging/rpms/389-ds-base/-/raw/r9/SOURCES/0004-CVE-2024-2199.patch";

Should the url refer to something more permanent than a branch name perhaps?
