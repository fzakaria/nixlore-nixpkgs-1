From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 19 May 2024 09:55:41 +0000
Message-ID: <290715.rc1605993981@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605899927@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605899927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605993981
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +          fixupPhase = ''
> +            runHook preFixup
> +
> +            # Remove timestamp and sort the json files
> +            rm -rf $out/v3/tmp
> +            for f in $(find $out -name "*.json"); do
> +              sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f

I don't think every JSON file has this `checkedAt` value
