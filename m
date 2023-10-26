From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Thu, 26 Oct 2023 14:20:04 +0000
Message-ID: <263149.rc1373261571@nixpkgs.nixlore.dev>
In-Reply-To: <263149.rc1373236844@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev> <263149.rc1373236844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#discussion_r1373261571
X-GitHub-Login: thillux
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

Probably not everyone, but for more dedicated or appliance use cases the minimal build removes the interpreter dependency and tools for fetching firmware updates from the Internet. One has to know his hardware in advance in this case and provide the correct firmware binary himself.
