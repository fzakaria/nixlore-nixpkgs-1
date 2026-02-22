From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Sun, 22 Feb 2026 04:11:02 +0000
Message-ID: <353890.rc2837093309@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r2837093309
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,772 @@
> [...]
> +        description = "IP address to bind to. If empty, defaults to same as ip.";
> +      };
> +
> +      dataDir = lib.mkOption {
> +        type = lib.types.str;
> +        default = "${baseDir}/master";
> +        description = "Data directory for master.";
> +      };

Minor nitpick but as these options seem to be duplicated between all the submodules it might be a good idea to create an `mkCommonOptions` function that takes an attribute set for the default values of these options, covering the options `port`, `grpcPort`, `ip`, `ipBind`, `dataDir`, `metricsPort`.

I'd imagine a function along the lines of `mkCommonOptions = { serverType, port, grpcPort, ip ? null, ipBind ? "", dataDir, metricsPort }: ...` seeing as how some of these defaults are always set to the same default those could be dropped from the function however; Using the `serverType` input to fill the descriptions that reference master, volume etc.
