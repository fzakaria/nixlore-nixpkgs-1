From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Thu, 26 Oct 2023 14:44:00 +0000
Message-ID: <263149.rc1373297967@nixpkgs.nixlore.dev>
In-Reply-To: <263149.rc1373236844@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev> <263149.rc1373236844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#discussion_r1373297967
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mstflint/default.nix b/pkgs/tools/misc/mstflint/default.nix
> @@ -4,23 +4,84 @@
> [...]
> +      --replace \
> +      'exec $PYTHON_EXEC $SCRIPT_PATH "$@"' \
> +      'export PATH=$PATH:${lib.makeBinPath [ (placeholder "out") pciutils busybox]}; exec ${python3}/bin/python3 $SCRIPT_PATH "$@"'
> +  '';
> +
> +  configureFlags = [
> +    "--enable-xml2"
> +  ] ++ lib.optional (!minimalBuild) [

The problem with these flags is that hydra will only ever build the default version. So if there is no harm for everyone to have the full version I would vote against the feature flag.
