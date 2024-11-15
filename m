From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot-node-agent: init at 1.22.2
Date: Fri, 15 Nov 2024 16:11:10 +0000
Message-ID: <346845.rc1844117211@nixpkgs.nixlore.dev>
In-Reply-To: <346845.rc1838429780@nixpkgs.nixlore.dev>
References: <346845@nixpkgs.nixlore.dev> <346845.rc1838429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346845#discussion_r1844117211
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [ systemdLibs ];
> +
> +  CGO_CFLAGS = "-I ${systemdLibs}/include";
> +
> +  meta = {
> +    description = "Prometheus exporter based on eBPF";

My understanding, based on https://github.com/NixOS/nixpkgs/tree/master/pkgs#category-hierarchy is that (almost) everything lives under `by-name` these days. Another reason for doing this is that while functionality-wise the developers decided to describe this as a prometheus exporter, it's mainly tied to the `coroot` package instead of prometheus.
