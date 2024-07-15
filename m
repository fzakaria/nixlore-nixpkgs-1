From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 15 Jul 2024 22:58:40 +0000
Message-ID: <326623.rc1678485474@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1678485474
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,42 @@
> [...]
> -      cfg.package
> -    ];
> -  };
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.packages = [ cfg.package ];
>  
> +    system.activationScripts.openvpn3-admin-init-config = ''

OpenVPN 3 Linux used some "expected distro defaults" detected at compile time earlier.  But that failed badly where lots of various cloud providers actually mangling the distribution images enough so it failed and required manual intervention.  Running the `openvpn3-admin init-config` as a "post installation scriptlet" solved that on essentially all the popular distributions cloud providers typically provide.

You could run `openvpn3-admin init-config` as part of the compilation phase - like after the main build has completd, if it's expected that NixOS has some kind of a "standard base setup".  The `openvpn3-admin init-config` also can also take a `--state-dir` argument pointing at a directory where to save the configs, so that can be collected into a directory where the packaging can preserve it.  Just be sure that the final installed `/var/lib/openvpn3` + `/var/lib/openvpn3/configs` directories and the files stored there have the proper file access setup.  You see the output of that command to see what it really tests for; that's what you need to ensure is correctly packaged.
