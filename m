From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Tue, 14 May 2024 03:28:02 +0000
Message-ID: <309573.rc1599327272@nixpkgs.nixlore.dev>
In-Reply-To: <309573.rc1597784601@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.rc1597784601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1599327272
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +
> +    echo "Running make deps..."
> +    make -C $out/src/src deps
> +
> +    echo "Running make TARGET=agent..."
> +    export OSSEC_LIBS="-lzstd"
> +    make -C $out/src/src -j $(nproc) -d TARGET=agent INSTALLDIR=$out build
> +  '';

I have implicit build working in 75f109a71688e6edb77f8e1f97afd5477e12b3fb but this introduces a vague "unexpected end-of-file" error after the derivation completes all phases. I was able to narrow it down to this after commenting out multiple blocks and then introducing `buildPhase = ":";` into the derivation. `--show-trace` doesn't produce anything. Latest master commit was 714c88bc0ece31447992261d3acb6eb7d0b70592

![image](https://github.com/NixOS/nixpkgs/assets/29584664/87f51a5c-a5ad-4513-948e-a73fb73474ec)
