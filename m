From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Fri, 14 Feb 2025 09:30:23 +0000
Message-ID: <381881.rc1955828545@nixpkgs.nixlore.dev>
In-Reply-To: <381881.rc1955711854@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev> <381881.rc1955711854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1955828545
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "openrgb";
> -  version = "0.9";
> +  version = "0.9-unstable-2025-02-13";

> I need

I understand where you're coming from, however as a distro we have to take into account the interests of users as a whole, and the general expectation is for us to package released versions unless the released version is broken for most people or the project switched to a rolling release model.

Fortunately nix makes it easy for you to override openrgb in your own system:

```nix
openrgb.overrideAttrs rec {
  version = "0.9-unstable-2025-02-13"
  src = fetchFromGitLab {
    owner = "CalcProgrammer1";
    repo = "OpenRGB";
    rev = "release_${version}";
    hash = "sha256-XBLj4EfupyeVHRc0pVI7hrXFoCNJ7ak2yO0QSfhBsGU=";
    rev = "bb6f8e2dddc1f5ba218275150b22f37b095b9e4f";
    hash = "sha256-6zOyY2CcUUIyhrp2H2jBAJqcjAbppDUGewCZZSUUeHo=";
  };
}
```

If the current dev version really is more stable you could ask upstream for a new release (I know it's more work, but it's the proper way to update this package for everyone). On their website they state otherwise though:

> Download OpenRGB Pipeline (Experimental)
> Often updated with new features and support for new devices, but less tested
