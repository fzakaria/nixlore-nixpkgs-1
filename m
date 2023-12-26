From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: set meta attribute for bootstrap binary derivation
Date: Tue, 26 Dec 2023 06:00:55 +0000
Message-ID: <276857.rc1436260227@nixpkgs.nixlore.dev>
In-Reply-To: <276857.patch.92d5c465a8b4@nixpkgs.nixlore.dev>
References: <276857@nixpkgs.nixlore.dev> <276857.patch.92d5c465a8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276857#discussion_r1436260227
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
> @@ -38,4 +38,14 @@ stdenv.mkDerivation rec {
>      ln -s $out/share/go/bin/go $out/bin/go
>      runHook postInstall
>    '';
> +
> +  meta = with lib; {
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";

```suggestion
    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor version}";
```
