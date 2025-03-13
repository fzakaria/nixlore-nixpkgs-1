From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Thu, 13 Mar 2025 13:23:52 +0000
Message-ID: <389363.rc1993515087@nixpkgs.nixlore.dev>
In-Reply-To: <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev> <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#discussion_r1993515087
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -0,0 +1,277 @@
> [...]
> +    # we want to use our own git, don't try downloading it
> +    substituteInPlace static/node_modules/dugite/package.json \
> +      --replace-fail '"postinstall"' '"_postinstall"'
> +
> +    # this doesn't seem to build with electron-headers
> +    rm static/node_modules/macos-alias/binding.gyp
> +    pushd static
> +    npm rebuild --verbose

TODO: Remove references to `nodedir` from binaries/build info.
`nix-store --query --references ...`

TODO: maybe only patch shebangs in `.bin`?
