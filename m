From: "KristianAN" <KristianAN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Tue, 03 Sep 2024 14:00:09 +0000
Message-ID: <321599.rc1742118535@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1740193912@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1740193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1742118535
X-GitHub-Login: KristianAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bleep $out/bin/.bleep-wrapped
> +    makeWrapper $out/bin/.bleep-wrapped $out/bin/bleep \
> +      --argv0 "$out/bin/bleep"

Removed it
