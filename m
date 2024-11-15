From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot-node-agent: init at 1.22.2
Date: Fri, 15 Nov 2024 16:26:47 +0000
Message-ID: <346845.rc1844136830@nixpkgs.nixlore.dev>
In-Reply-To: <346845.rc1838429780@nixpkgs.nixlore.dev>
References: <346845@nixpkgs.nixlore.dev> <346845.rc1838429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346845#discussion_r1844136830
X-GitHub-Login: FliegendeWurst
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

You are right, https://github.com/NixOS/nixpkgs/blob/master/nixos%2Fmodules%2Fservices%2Fmonitoring%2Fprometheus%2Fexporters.md doesn't say anything about that. Then it is okay
