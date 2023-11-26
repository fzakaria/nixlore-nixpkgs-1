From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kamailio: 5.7.2 -> 5.7.3, refactor expression
Date: Sun, 26 Nov 2023 21:32:04 +0000
Message-ID: <269455.rc1405480697@nixpkgs.nixlore.dev>
In-Reply-To: <269455.rc1405461680@nixpkgs.nixlore.dev>
References: <269455@nixpkgs.nixlore.dev> <269455.rc1405461680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269455#discussion_r1405480697
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
> @@ -1,76 +1,111 @@
> [...]
> +    echo 'GREP="${gnugrep}/bin/grep "' >> $out/etc/kamailio/kamctlrc
> +    echo 'EGREP="${gnugrep}/bin/grep -E"' >> $out/etc/kamailio/kamctlrc
> +    echo 'SED="${gnused}/bin/sed"' >> $out/etc/kamailio/kamctlrc
> +    echo 'LAST_LINE="${coreutils}/bin/tail -n 1"' >> $out/etc/kamailio/kamctlrc
> +    echo 'EXPR="${gnugrep}/bin/expr"' >> $out/etc/kamailio/kamctlrc
>    '';
>  
> +  enableParallelBuilding = true;

parallel building is only a default for Cmake. If you remove this is becomes a serial build.
