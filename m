From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: refactor, wrap with runtime inputs, enable checks, add maintainer
Date: Fri, 24 Nov 2023 20:08:09 +0000
Message-ID: <268840.rc1404625485@nixpkgs.nixlore.dev>
In-Reply-To: <268840.rc1403148787@nixpkgs.nixlore.dev>
References: <268840@nixpkgs.nixlore.dev> <268840.rc1403148787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268840#discussion_r1404625485
X-GitHub-Login: pbsds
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

True, yet i prefer to keep it. [postgresqlTestHook](https://github.com/NixOS/nixpkgs/blob/0bd59c54ef06bc34eca01e37d689f5e46b3fe2f1/pkgs/build-support/setup-hooks/postgresql-test-hook/postgresql-test-hook.sh) also cleans up after itself.
