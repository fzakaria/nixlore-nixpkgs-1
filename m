From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skkDictionaries: split up skk-dicts
Date: Tue, 07 Nov 2023 21:15:14 +0000
Message-ID: <266144.rc1385594588@nixpkgs.nixlore.dev>
In-Reply-To: <266144.patch.7720f1a3f39e@nixpkgs.nixlore.dev>
References: <266144@nixpkgs.nixlore.dev> <266144.patch.7720f1a3f39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266144#discussion_r1385594588
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
> @@ -1,77 +1,192 @@
> [...]
> -    done
> +        installPhase = ''
> +          runHook preInstall
> +        '' + lib.concatMapStrings
> +          (file: ''
> +            install -Dm644 \
> +              ${lib.escapeShellArg file} \
> +              $out/share/skk/${lib.escapeShellArg (baseNameOf file)}

Since this change increases the number of packaged dictionaries, I have moved the install path from `$out/share` to `$out/share/skk` for better organization. This path is also  adopted by Debian and RedHat.
