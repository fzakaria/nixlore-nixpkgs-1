From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 07:23:39 +0000
Message-ID: <330897.rc1696451765@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696451765
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -8,32 +8,22 @@
> [...]
> -      -    conf.check_cfg(package='libpcap', uselib_store='PCAP',
> -      +    conf.check_cfg(package="", uselib_store='PCAP',
> -    EOF
> -  '';
> -
>    nativeBuildInputs = [ pkg-config sphinx wafHook ];
> -  buildInputs = [ libpcap ndn-cxx openssl ];
> +  buildInputs = [ dpkg libpcap ndn-cxx openssl ];

Why is this workaround no longer required? Does it have something to do with `dpkg`?
