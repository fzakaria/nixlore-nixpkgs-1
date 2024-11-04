From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Mon, 04 Nov 2024 02:04:54 +0000
Message-ID: <326772.rc1827126291@nixpkgs.nixlore.dev>
In-Reply-To: <326772.rc1826998678@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.rc1826998678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1827126291
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $dst_bin/s7-repl s7test.scm

I think it is because the `ffitest` was not moved to `$out/bin` when I refactored this from `checkPhase` to `installCheckPhase`. 😕
