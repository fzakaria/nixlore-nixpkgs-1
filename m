From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalplatform: init at 2.4.0-unstable-2025-03-23
Date: Mon, 24 Mar 2025 11:24:04 +0000
Message-ID: <392260.rc2009984280@nixpkgs.nixlore.dev>
In-Reply-To: <392260.patch.8da62125ef77@nixpkgs.nixlore.dev>
References: <392260@nixpkgs.nixlore.dev> <392260.patch.8da62125ef77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392260#discussion_r2009984280
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  # libglobalplatform.so uses dlopen() to load specified connection plugins at runtime.
> +  # Currently, libgppcscconnectionplugin.so is the only plugin included.
> +  # The user has to specify custom plugin locations by setting LD_LIBRARY_PATH.
> +
> +  postFixup = ''
> +    patchelf $out/lib/libglobalplatform.so --add-rpath "$out/lib"

Darwin builds seems to be failing on this. I'm not familiar enough with darwin to suggest a solution. Is it common for darwin to use patchelf?
