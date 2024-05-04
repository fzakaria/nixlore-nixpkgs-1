From: "luna-1024" <luna-1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-hl3170cdw: init at 1.1.4-0
Date: Sat, 04 May 2024 16:08:46 +0000
Message-ID: <305014.rc1590011476@nixpkgs.nixlore.dev>
In-Reply-To: <305014.patch.a2a19c2144df@nixpkgs.nixlore.dev>
References: <305014@nixpkgs.nixlore.dev> <305014.patch.a2a19c2144df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305014#discussion_r1590011476
X-GitHub-Login: luna-1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix b/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      --set LD_PRELOAD "${pkgsi686Linux.libredirect}/lib/libredirect.so" \
> +      --set NIX_REDIRECTS "/opt=$out/opt"
> +
> +    # cups fixup
> +    substituteInPlace $out/lib/cups/filter/brother_lpdwrapper_${model} \
> +      --replace-fail /opt/brother/Printers/${model}/lpd "$dir/lpd" \
> +      --replace-fail /opt/brother/Printers/${model}/inf "$dir/inf" \
> +      --replace-fail /opt/brother/Printers/${model}/cupswrapper "$dir/cupswrapper" \

The 3 similar replacements here should be combined.

Will make this fix.

Edit: Completed
