From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix build for FreeBSD
Date: Tue, 18 Mar 2025 14:51:25 +0000
Message-ID: <387520.rc2001244237@nixpkgs.nixlore.dev>
In-Reply-To: <387520.patch.f4299e69b382@nixpkgs.nixlore.dev>
References: <387520@nixpkgs.nixlore.dev> <387520.patch.f4299e69b382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387520#discussion_r2001244237
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
> @@ -103,6 +103,13 @@ stdenv.mkDerivation rec {
>        # yes, this is correct. nixpkgs uses "host" for the platform the binary will run on whereas nss uses "host" for the platform that the build is running on
>        target = getArch stdenv.hostPlatform;
>        host = getArch stdenv.buildPlatform;
> +      host_system =

I think we should either
- rename the variables above, and move down the comment,
- rename `host_system` to `target_system`.

Also, it looks like we could use `stdenv.hostPlatform.uname.system` for this?
