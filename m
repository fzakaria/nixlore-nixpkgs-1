From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Thu, 14 Mar 2024 19:17:51 +0000
Message-ID: <293817.rc1525379765@nixpkgs.nixlore.dev>
In-Reply-To: <293817.patch.86feff1d442f@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.patch.86feff1d442f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1525379765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/client.nix b/pkgs/by-name/yo/your_spotify/client.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    pushd ./apps/client/
> +    yarn --offline run build
> +    export API_ENDPOINT="${apiEndpoint}"
> +    substituteInPlace scripts/run/variables.sh --replace-quiet '/app/apps/client/' "./"
> +    patchShebangs --build ./scripts/run/variables.sh
> +    cat ./scripts/run/variables.sh

```suggestion
```
