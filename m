From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Fri, 12 Jan 2024 05:31:14 +0000
Message-ID: <278969.rc1449860942@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1449167140@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1449167140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1449860942
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
> @@ -26,26 +27,41 @@ let
> [...]
> +    substituteInPlace internal/config/config_test.go \
> +      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> +
> +    substituteInPlace tools/container/toolkit/toolkit.go \
> +      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> +
> +    substituteInPlace cmd/nvidia-ctk/hook/update-ldcache/update-ldcache.go \
> +      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'

I think the correct patch would be to make ldconfig optional. Using ldconfig the way they do is wrong by design
