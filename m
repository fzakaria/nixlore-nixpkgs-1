From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Thu, 21 Nov 2024 19:21:43 +0000
Message-ID: <356622.rc1852721313@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1852629187@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1852629187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1852721313
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,28 +1,114 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    wrapProgramShell $out/share/pyfa/pyfa \
> +      ''${gappsWrapperArgs[@]} \
> +
> +    runHook postFixup
> +  '';

It'd work if a) the file is executable and b) has a python shebang. Lemme try this for myself first
