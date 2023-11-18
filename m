From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshot: init at 1.2.3
Date: Sat, 18 Nov 2023 10:37:04 +0000
Message-ID: <268237.rc1398185622@nixpkgs.nixlore.dev>
In-Reply-To: <268237.patch.849bbaedae49@nixpkgs.nixlore.dev>
References: <268237@nixpkgs.nixlore.dev> <268237.patch.849bbaedae49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268237#discussion_r1398185622
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshot/package.nix b/pkgs/by-name/hy/hyprshot/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 hyprshot -t "$out/bin"
> +    wrapProgram "$out/bin/hyprshot" \
> +      --prefix PATH ":" ${lib.makeBinPath[
> +        hyprland jq grim slurp wl-clipboard libnotify
> +      ]}

```suggestion
      --prefix PATH ":" ${lib.makeBinPath [
          hyprland jq grim slurp wl-clipboard libnotify
        ]}
```
Makes a little clearer that the list is an argument to `lib.makeBinPath` and not `wrapProgram`
