From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Mon, 05 Aug 2024 07:53:39 +0000
Message-ID: <332229.rc1703691892@nixpkgs.nixlore.dev>
In-Reply-To: <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703691892
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -159,116 +168,202 @@ let
> [...]
> -      response="$(curl --silent --fail $url)"
> -      version="$(jq ".releases[0].version" --raw-output <<< $response)"
> -      update-source-version ${finalAttrs.pname} $version --ignore-same-hash
> +    unpackPhase = ''
> +      runHook preUnpack
> +      ar x $src
> +      tar xf data.tar.xz
> +      runHook postUnpack

Good job on adding the hooks, why didn't I fix that sooner.
