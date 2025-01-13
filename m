From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-theme: don't litter /
Date: Mon, 13 Jan 2025 01:32:23 +0000
Message-ID: <373314.rc1912591338@nixpkgs.nixlore.dev>
In-Reply-To: <373314.patch.4e89837f4e47@nixpkgs.nixlore.dev>
References: <373314@nixpkgs.nixlore.dev> <373314.patch.4e89837f4e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373314#discussion_r1912591338
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
> @@ -25,7 +25,8 @@ stdenvNoCC.mkDerivation (self: {
>    sourceRoot = "${self.src.name}/themes";
>    installPhase = ''
>      runHook preInstall
> -    install -Dt $out *.toml
> +    mkdir -p $out/share/$pname
> +    install -Dt $out/share/$pname *.toml

```suggestion
    install -Dt $out/share/alacritty-theme *.toml
```
Avoid interpolating `pname`. Changing `pname` should never alter the build output.
