From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: add installWrapper option
Date: Fri, 27 Dec 2024 13:45:25 +0000
Message-ID: <368539.rc1898520600@nixpkgs.nixlore.dev>
In-Reply-To: <368539.patch.64b06b0a1948@nixpkgs.nixlore.dev>
References: <368539@nixpkgs.nixlore.dev> <368539.patch.64b06b0a1948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368539#discussion_r1898520600
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -9,11 +9,27 @@ let
> [...]
> +    runCommand "swapspace"
> +      {
> +        buildInputs = [ makeWrapper ];
> +      }
> +      ''
> +        mkdir -p $out/bin
> +        makeWrapper ${lib.getExe cfg.package} $out/bin/swapspace \
> +          --add-flags "-c ${configFile}"

```suggestion
        mkdir -p "$out/bin"
        makeWrapper '${lib.getExe cfg.package}' "$out/bin/swapspace" \
          --add-flags "-c '${configFile}'"
```
Let's add some quotes around the variables, as is good practice with bash code. If they contain special characters like spaces, it will still work. Can you please check that the test still runs correctly?
