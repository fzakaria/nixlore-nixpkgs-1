From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dsf2flac: fix build, clean up & unstable-2021-07-31 -> unstable-2025-01-31
Date: Sun, 15 Jun 2025 12:45:08 +0000
Message-ID: <414926.rc2147841317@nixpkgs.nixlore.dev>
In-Reply-To: <414926.patch.4285cec612d1@nixpkgs.nixlore.dev>
References: <414926@nixpkgs.nixlore.dev> <414926.patch.4285cec612d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414926#discussion_r2147841317
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsf2flac/package.nix b/pkgs/by-name/ds/dsf2flac/package.nix
> @@ -38,16 +38,16 @@ stdenv.mkDerivation {
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "DSD to FLAC transcoding tool";
>      homepage = "https://github.com/hank/dsf2flac";
> -    license = licenses.gpl2;
> -    maintainers = with maintainers; [ artemist ];
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```

`lib.licences.gpl2` is deprecated, see lib/licenses.nix.
