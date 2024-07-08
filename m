From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl-gcc: init at 4.1.0
Date: Mon, 08 Jul 2024 15:41:32 +0000
Message-ID: <322259.rc1668877931@nixpkgs.nixlore.dev>
In-Reply-To: <322259.patch.8dbbabec08ce@nixpkgs.nixlore.dev>
References: <322259@nixpkgs.nixlore.dev> <322259.patch.8dbbabec08ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322259#discussion_r1668877931
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdl/test-simple.nix b/pkgs/by-name/gh/ghdl/test-simple.nix
> @@ -1,19 +1,22 @@
> [...]
>  in
>  stdenv.mkDerivation {
>    name = "ghdl-test-simple";
>    meta.timeout = 300;
>    nativeBuildInputs = [ ghdl ];
> +
> +  LIBRARY_PATH = lib.optionalString (backend == "gcc") "${stdenv.cc.libc}/lib";
> +

It's not great that setting `LIBRARY_PATH` is necessary for `ghdl-gcc` to be used, since users won't know about that. This is what the gcc wrapper normally fixes. In this case, it would be good to wrap the ghdl executable in `ghdl-gcc` to set `LIBRARY_PATH`. See https://gist.github.com/CMCDragonkai/9b65cbb1989913555c203f4fa9c23374 for an example. That would ensure that `nix-shell -p ghdl-gcc` would just work.
```suggestion
```
