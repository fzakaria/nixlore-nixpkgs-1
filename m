From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Sat, 05 Apr 2025 08:39:30 +0000
Message-ID: <393952.rc2029813236@nixpkgs.nixlore.dev>
In-Reply-To: <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2029813236
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -47,14 +50,22 @@ stdenv.mkDerivation {
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Novel multimodal search and retrieval engine";
>      homepage = "https://github.com/re-Isearch/";
> -    license = licenses.asl20;
> -    maintainers = [ maintainers.astro ];
> +    license = lib.licenses.asl20;

Let's specify that this only builds on `x86_64-linux`.

```suggestion
    license = lib.licenses.asl20;
    platforms = [ "x86_64-linux" ];
```

It never worked for `aarch64-linux` anyways, but we can investigate making it work in a followup PR.
