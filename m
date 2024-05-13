From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 13:14:45 +0000
Message-ID: <309573.rc1598458847@nixpkgs.nixlore.dev>
In-Reply-To: <309573.rc1598053048@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.rc1598053048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1598458847
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    make -C $out/src/src deps
> +
> +    echo "Running make TARGET=agent..."
> +    export OSSEC_LIBS="-lzstd"
> +    make -C $out/src/src -j $(nproc) -d TARGET=agent INSTALLDIR=$out build
> +  '';
> +
> +  fixupPhase = ":";

> Not sure, it was left in from previous work. I'll test without it, if the phase goes through without any bash instructions like this.

My gut feeling would be that these were used to skip over certain phases, but nowadays that should be done by setting `doCheck`/`doBuild`/... to false.
