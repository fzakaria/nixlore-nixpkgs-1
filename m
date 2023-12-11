From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgproxy, nixos/cgproxy: init at 0.20
Date: Mon, 11 Dec 2023 10:39:40 +0000
Message-ID: <273492.rc1422278180@nixpkgs.nixlore.dev>
In-Reply-To: <273492.rc1422254518@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev> <273492.rc1422254518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492#discussion_r1422278180
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgproxy.nix b/nixos/modules/services/networking/cgproxy.nix
> @@ -0,0 +1,110 @@
> [...]
> +      settings = mkOption {
> +        description = lib.mdDoc ''
> +          options priority:
> +          program_noproxy > program_proxy > cgroup_noproxy > cgroup_proxy
> +          enable_ipv6 = enable_ipv4 > enable_dns > enable_tcp = enable_udp
> +          command cgproxy and cgnoproxy always have highest priority
> +
> +          Note: cgroup in configuration need to be exist, otherwise ignored

> Could we assert this?

Nope, this is from upstream README and seems related to the `cgroup` at runtime, nix cannot handle this. I think this note may be unnecessary.
