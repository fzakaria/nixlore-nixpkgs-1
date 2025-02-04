From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Tue, 04 Feb 2025 14:52:24 +0000
Message-ID: <377439.rc1941332396@nixpkgs.nixlore.dev>
In-Reply-To: <377439.patch.1ca176427921@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.patch.1ca176427921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1941332396
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +  setupHook = writeText "setupHook.sh" ''
> +    addCoqPath () {
> +      if test -d "''$1/lib/coq/${rocq-version}/user-contrib"; then
> +        export COQPATH="''${COQPATH-}''${COQPATH:+:}''$1/lib/coq/${rocq-version}/user-contrib/"
> +      fi
> +    }
> +

Is it wise to use the `COQPATH` environment variable? What about using `ROCQPATH` instead?
