From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 20 Nov 2024 11:45:44 +0000
Message-ID: <355053.rc1850177060@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1849847398@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1849847398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1850177060
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh
> @@ -0,0 +1,30 @@
> +yarnBerryConfigHook(){
> +    echo "Executing yarnBerryConfigHook"
> +
> +    # Use a constant HOME directory
> +    mkdir -p /tmp/home
> +    export HOME=/tmp/home

Should be constant on Linux, but not necessarily on darwin because darwin doesn't have linux's filesystem namespaces / chroot, so there's no way to ensure the same build dir is free.

I'm not sure about the nix shell issue though. It feels like a bug in nix shell tbh. It should set these env vars appropriately, but I get that might be difficult to fix right now, so happy to keep it /tmp if this is an issue.

I'd still leave a comment linking to the github issue though.
