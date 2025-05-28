From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix Darwin and musl tests
Date: Wed, 28 May 2025 08:13:46 +0000
Message-ID: <409705.rc2111233127@nixpkgs.nixlore.dev>
In-Reply-To: <409705.rc2103226207@nixpkgs.nixlore.dev>
References: <409705@nixpkgs.nixlore.dev> <409705.rc2103226207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409705#discussion_r2111233127
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -134,69 +134,75 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      for f in regress/sftp-cmds.sh regress/forwarding.sh; do
> +        substituteInPlace $f --replace '/bin' "$(dirname $(type -p ls))"
> +      done
> +
> +      # set up NIX_REDIRECTS for direct invocations
> +      set -a; source ~/.ssh/environment.base; set +a
> +    ''
> +    + lib.optionalString (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) ''

I think softhsm is available on `unix` so we may need this one to be specifically "not Darwin and musl"?
