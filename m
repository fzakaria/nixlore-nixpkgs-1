From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pastebinit: change upstream to maintained fork, add tests, and manpage
Date: Tue, 21 Nov 2023 07:56:04 +0000
Message-ID: <268803.rc1400154257@nixpkgs.nixlore.dev>
In-Reply-To: <268803@nixpkgs.nixlore.dev>
References: <268803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268803#discussion_r1400154257
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/default.nix b/pkgs/tools/misc/pastebinit/default.nix
> @@ -3,47 +3,74 @@
> [...]
> -    substituteInPlace $out/bin/pastebinit --replace "'/etc/pastebin.d" "'$out/etc/pastebin.d"
> +    substituteInPlace $out/bin/pastebinit --subst-var-by "etc" "$out/etc"
> +    installManPage pastebinit.1
> +  '';
> +
> +  doCheck = true;
> +  nativeCheckInputs = buildInputs ++ [ wget cacert ];
> +  checkPhase = ''

This check does not require any 'intermediate' build results, but only the 'installed' package, right? In that case I think it belongs in `passthru.tests` instead (see for example https://nixos.org/manual/nixpkgs/unstable/#var-meta-tests, but we should definitely improve those docs)
