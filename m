From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: refactor, wrap with runtime inputs, enable checks, add maintainer
Date: Thu, 23 Nov 2023 09:54:13 +0000
Message-ID: <268840.rc1403148787@nixpkgs.nixlore.dev>
In-Reply-To: <268840.patch.e928afbe8b54@nixpkgs.nixlore.dev>
References: <268840@nixpkgs.nixlore.dev> <268840.patch.e928afbe8b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268840#discussion_r1403148787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    Xvfb $DISPLAY -screen 5 1024x768x8 &
> +    xvfb_pid=$!
> +  '';
> +
> +  postCheck = lib.optionalString stdenv.isLinux ''
> +    # cleanup the virtual x11 display
> +    kill $xvfb_pid
> +  '';

This shouldn't be required and the sandbox should clean this up after the build is done.
