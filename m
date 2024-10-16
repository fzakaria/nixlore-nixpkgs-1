From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn-local-agent: init at 0-unstable-2024-10-10
Date: Wed, 16 Oct 2024 15:23:52 +0000
Message-ID: <349048.rc1803336397@nixpkgs.nixlore.dev>
In-Reply-To: <349048.rc1803307756@nixpkgs.nixlore.dev>
References: <349048@nixpkgs.nixlore.dev> <349048.rc1803307756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349048#discussion_r1803336397
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn-local-agent/package.nix b/pkgs/by-name/pr/proton-vpn-local-agent/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  sourceRoot = "${src.name}/python-proton-vpn-local-agent";
> +
> +  installPhase = ''
> +    # manually install the python binding
> +    mkdir -p $out/${python3.sitePackages}/proton/vpn/
> +    cp ./target/x86_64-unknown-linux-gnu/release/libpython_proton_vpn_local_agent.so $out/${python3.sitePackages}/proton/vpn/local_agent.so

> Thanks for this PR. This line is hardcoded to a specific arch, does the local agent only work on x86_64-linux, or can it be run on others? You might also want to put the platforms that are supported in the meta field so that nix will alert if building on a non-supported arch

For now I've marked the supported architectures with 'lib.platforms.linux' same as the protonvpn app.
