From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.systemd: fix build
Date: Mon, 15 Jan 2024 15:08:09 +0000
Message-ID: <281068.rc1452490362@nixpkgs.nixlore.dev>
In-Reply-To: <281068.rc1452480272@nixpkgs.nixlore.dev>
References: <281068@nixpkgs.nixlore.dev> <281068.rc1452480272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281068#discussion_r1452490362
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -208,6 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0017-core-don-t-taint-on-unmerged-usr.patch
>      ./0018-tpm2_context_init-fix-driver-name-checking.patch
>      ./0019-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
> +  ] ++ lib.optional (!stdenv.hostPlatform.isMusl) [

I think Musl is also Linux:

![image](https://github.com/NixOS/nixpkgs/assets/5861043/5ce0b71c-3749-4ec6-bf9c-1ad87846308b)
