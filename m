From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 13:49:09 +0000
Message-ID: <346680.rc1791917287@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1789470458@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1789470458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1791917287
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -1,129 +1,145 @@
> [...]
> -  x-ken-all = fetchurl {
> -    url =
> -      "https://osdn.net/projects/ponsfoot-aur/storage/mozc/x-ken-all-${zipcode_rel}.zip";
> -    sha256 = "ExS0Cg3rs0I9IOVbZHLt8UEfk8/LmY9oAHPVVlYuTPw=";
> -  };
> -
> -in clangStdenv.mkDerivation {
> +{

Not sure what is up with the error. Letting the package stay is probably fine. You could also consider moving both. In that case, you'd just put the contents above into `pkgs/by-name/fcitx5-mozc-ut/package.nix` like this:

```nix
{
  fcitx5-mozc,
  mozc-ut,
}:

fcitx5-mozc.override {
  mozc = mozc-ut;
}
```
