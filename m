From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Thu, 14 Mar 2024 19:33:05 +0000
Message-ID: <293817.rc1525397792@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1525380152@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1525380152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1525397792
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/client.nix b/pkgs/by-name/yo/your_spotify/client.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook preBuild
> +    pushd ./apps/client/
> +    yarn --offline run build
> +    export API_ENDPOINT="${apiEndpoint}"
> +    substituteInPlace scripts/run/variables.sh --replace-quiet '/app/apps/client/' "./"
> +    patchShebangs --build ./scripts/run/variables.sh
> +    cat ./scripts/run/variables.sh
> +    chmod +x ./scripts/run/variables.sh

True. Fixed it.
