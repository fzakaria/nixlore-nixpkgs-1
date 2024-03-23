From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Sat, 23 Mar 2024 11:45:46 +0000
Message-ID: <298088.rc1536619887@nixpkgs.nixlore.dev>
In-Reply-To: <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536619887
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace package.json \
> +      --replace-warn "npx -y esbuild" "esbuild"
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/opcua-commander \
> +      --prefix PATH : "${lib.makeBinPath [nodejs]}"
> +  '';

```suggestion
```
It's already wrapped:
```
cat result/bin/opcua-commander
#! /nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e
exec "/nix/store/rlv9fcq70pniyrm3xy21wgk5rdhdh12h-nodejs-20.11.1/bin/node"  /nix/store/3z6nn7z4q3l15fm8y5jrcnjcscgi5hk6-opcua-commander-0.37.0/lib/node_modules/opcua-commander/bin/opcua-commander "$@"
```
