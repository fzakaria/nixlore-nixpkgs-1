From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 22:27:08 +0000
Message-ID: <403889.rc2072728769@nixpkgs.nixlore.dev>
In-Reply-To: <403889.rc2072722981@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.rc2072722981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072728769
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libgcc ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -D -m 0755 $src $out/bin/oakctl

> Nitpicking but sure :-D Also need change the line as there is not finalAttrs ;-)

Dumb copy-pasting on my side, sorry :sweat_smile: But see my new comment on that matter.

Regarding `stdenvNoCC`, maybe the `testers.version` need `stdenv`? Not sure but feels weird indeed to require the C compiler although there is noting to build per-se.
