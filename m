From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Thu, 18 Jul 2024 09:34:40 +0000
Message-ID: <326272.rc1682527489@nixpkgs.nixlore.dev>
In-Reply-To: <326272.patch.e6e55fbe78f0@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.patch.e6e55fbe78f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1682527489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  pname = "libfprint-2-tod1-broadcom";
> +  inherit src version;
> +
> +  buildInputs       = [ libfprint-tod openssl wrapperLib ];
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  installPhase = ''
> +    install -D -t "$out/lib/libfprint-2/tod-1/" -m 644 -v usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod-1-broadcom.so

Hardcoding x86_64-linux here is not very cross friendly
