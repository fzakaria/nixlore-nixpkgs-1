From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Sat, 02 Nov 2024 14:01:31 +0000
Message-ID: <348979.rc1826574342@nixpkgs.nixlore.dev>
In-Reply-To: <348979.rc1826555739@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev> <348979.rc1826555739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#discussion_r1826574342
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unyaffs/package.nix b/pkgs/by-name/un/unyaffs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D unyaffs -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +

It does not; not with: `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}' --show-trace`
It gives the above error.
But if it works on your end, then it should be fine.

Should I do `install -Dm755` here as well?
https://github.com/NixOS/nixpkgs/pull/348768/files#diff-be7c9fb7bc079cb971c9fecc802b56e54ec8567ff62d54d3270c72e02f04be34R58
