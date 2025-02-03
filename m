From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Mon, 03 Feb 2025 20:07:55 +0000
Message-ID: <377439.rc1939959297@nixpkgs.nixlore.dev>
In-Reply-To: <377439.patch.1ca176427921@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.patch.1ca176427921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1939959297
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +    { inherit lib stdenv fetchzip fetchurl; }
> +    { inherit release releaseRev; location = { owner = "coq"; repo = "coq";}; }
> +    args.version;
> +  version = fetched.version;
> +  rocq-version = args.rocq-version or (if version != "dev" then lib.versions.majorMinor version else "dev");
> +  csdpPatch = lib.optionalString (csdp != null) ''
> +    substituteInPlace plugins/micromega/sos.ml --replace "; csdp" "; ${csdp}/bin/csdp"
> +    substituteInPlace plugins/micromega/coq_micromega.ml --replace "System.is_in_system_path \"csdp\"" "true"

> WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}.

There is a similar issue few lines below.
