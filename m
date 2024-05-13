From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 14:35:19 +0000
Message-ID: <309573.rc1598590169@nixpkgs.nixlore.dev>
In-Reply-To: <309573.rc1598053048@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.rc1598053048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1598590169
X-GitHub-Login: V3ntus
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

That makes sense! I'll look into those options then, thank you
