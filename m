From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 12:18:51 +0000
Message-ID: <406825.rc2088806240@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088806240
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
> @@ -0,0 +1,127 @@
> [...]
> +        echo "The offending paths: $conflictingPaths"
> +        exit 1
> +      fi
> +
> +      touch "$out"
> +    '';
> +
> +    attrpathsPurity = runCommand "attrpaths-purity-check" { } ''

See 8353a681b5d6416b4c610dd54f1a176c554ead9b, fixed by 130a10524873af7f4e2bc100cd94ef4be43ce3a5.

The channel getting completely blocked by an eval issue when CI is saying eval is all okay is a terrible contributor experience – I’m sure @ConnorBaker can attest – and we should not let it happen.
