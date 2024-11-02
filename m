From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:45:05 +0000
Message-ID: <353157.rc1826600072@nixpkgs.nixlore.dev>
In-Reply-To: <353157.rc1826598776@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.rc1826598776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826600072
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    cp source/asmc/{asmc,asmc64} $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

I think the `mainProgram` depends on whether you’re targeting 32‐ or 64‐bit x86, so I’m not sure it’s worth us making the judgement call.
