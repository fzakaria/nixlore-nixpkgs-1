From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quba: init at 1.4.0
Date: Sat, 03 Aug 2024 00:20:38 +0000
Message-ID: <331572.rc1702416410@nixpkgs.nixlore.dev>
In-Reply-To: <331572.patch.368f21fed1bd@nixpkgs.nixlore.dev>
References: <331572@nixpkgs.nixlore.dev> <331572.patch.368f21fed1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331572#discussion_r1702416410
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quba/package.nix b/pkgs/by-name/qu/quba/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mv $out/bin/${name} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {

- #208242
```suggestion
  meta = {
```
add `lib.` to `license`, `sourceProvenance` & `maintainers`
