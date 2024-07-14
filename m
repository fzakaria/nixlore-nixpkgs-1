From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 14 Jul 2024 17:54:22 +0000
Message-ID: <326272.rc1677178376@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1677124339@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1677124339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1677178376
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +
> +  buildInputs       = [ libfprint-tod openssl wrapperLib ];
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  dontConfigure     = true;
> +
> +  installPhase = ''
> +    install -D -m 644 -v LICENCE.broadcom "$out/share/licenses/$pname/LICENSE"

I guess you're right, I just included it since it was also installed in the package file from some other Linux distribution (don't remember which one). Anyway, I removed it.
