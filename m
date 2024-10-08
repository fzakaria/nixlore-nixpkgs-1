From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 12:30:53 +0000
Message-ID: <346680.rc1791788414@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1789470458@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1789470458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1791788414
X-GitHub-Login: musjj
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

I tried to move it to `pkgs/by-name/fc/fcitx5-mozc/package.nix`, but for some reason it broke this line here in `all-packages.nix`:
```nix
fcitx5-mozc-ut = fcitx5-mozc.override { mozc = mozc-ut; };
```

```bash
$ nix build .#fcitx5-mozc-ut
error: undefined variable 'fcitx5-mozc'
```

Is there an additional thing I have to do to make it accessible in `all-packages.nix`? It seems to work just fine for `pkgs/by-name/mo/mozc/package.nix` though.
