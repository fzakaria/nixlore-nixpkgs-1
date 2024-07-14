From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 14 Jul 2024 16:29:56 +0000
Message-ID: <326272.rc1677166033@nixpkgs.nixlore.dev>
In-Reply-To: <326272.patch.e6e55fbe78f0@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.patch.e6e55fbe78f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1677166033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  src = fetchzip {
> +    url    = "http://dell.archive.canonical.com/updates/pool/public/libf/libfprint-2-tod1-broadcom/libfprint-2-tod1-broadcom_5.12.018.orig.tar.gz";
> +    sha256 = "sha256-0C2PpYpEJNrU+8NT95w4QV0J5nHQisMY94Czw3jQOzw=";
> +  };
> +
> +  buildInputs       = [ libfprint-tod openssl wrapperLib ];
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  dontConfigure     = true;

If there is no configure script, we don't need to disable the configure phase.
