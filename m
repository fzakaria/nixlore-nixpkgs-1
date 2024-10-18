From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Fri, 18 Oct 2024 02:36:24 +0000
Message-ID: <349436.rc1805753331@nixpkgs.nixlore.dev>
In-Reply-To: <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1805753331
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -28,9 +28,9 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = with lib; {
> -    maintainers = [ maintainers.khumba ];
> +    maintainers = [ maintainers.khumba ahoneybun];

The full expression for the attribute set representing you as a maintainer is `lib.maintainers.ahoneybun`.  The `with lib` puts everything in `lib` into scope, so `ahoneybun` still can't be referenced directly.  Either of the following lines would work:

    maintainers = [ maintainers.khumba maintainers.ahoneybun ];
    maintainers = with maintainers; [ khumba ahoneybun ];
