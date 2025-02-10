From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Mon, 10 Feb 2025 00:05:57 +0000
Message-ID: <379858.rc1948275779@nixpkgs.nixlore.dev>
In-Reply-To: <379858.patch.4dc9c3973f49@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev> <379858.patch.4dc9c3973f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#discussion_r1948275779
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,28 +1,27 @@
> [...]
> +  dontBuild = true;
>  
>    installPhase = ''
> -    install -D './${version}/bin/mas' "$out/bin/mas"
> -    installShellCompletion --cmd mas --bash './${version}/etc/bash_completion.d/mas'
> +    mkdir -p $out/bin
> +    cp mas $out/bin
>    '';

Preferably add `runHook preInstall` to the start and `runHook postInstall` to the end, but not blocking as it was already like this.

However, this is losing the shell completion. Hopefully it’s present in the `.pkg` and we can install it (and the Fish one too?); see [Homebrew’s formula](https://github.com/Homebrew/homebrew-core/blob/78e62c75bf9f222f69a5a5628b6d09efed499e71/Formula/m/mas.rb#L26-L27). Otherwise, it might be best to stick with the Homebrew bottle for now.

We should be able to build this from source and I might take a look at doing so another time.
