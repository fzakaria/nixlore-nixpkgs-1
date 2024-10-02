From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] seabios refactors
Date: Wed, 02 Oct 2024 21:51:30 +0000
Message-ID: <342692.rc1785287105@nixpkgs.nixlore.dev>
In-Reply-To: <342692.patch.dd122c58b1e4@nixpkgs.nixlore.dev>
References: <342692@nixpkgs.nixlore.dev> <342692.patch.dd122c58b1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342692#discussion_r1785287105
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -29,31 +58,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    install -Dm644 out/${biosfile} -t $out/share/seabios/
>  
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    build-type = ___build-type;
> +    firmware-location = "${finalAttrs.finalPackage}/share/seabios/${biosfile}";

```suggestion
    firmware = "${finalAttrs.finalPackage}/share/seabios/${biosfile}";
```
For parity with OVMF.
