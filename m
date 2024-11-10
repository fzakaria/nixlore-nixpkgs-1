From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] niri: 0.1.9 -> 0.1.10
Date: Sun, 10 Nov 2024 19:56:53 +0000
Message-ID: <355047.rc1835770405@nixpkgs.nixlore.dev>
In-Reply-To: <355047.patch.b3057fce636d@nixpkgs.nixlore.dev>
References: <355047@nixpkgs.nixlore.dev> <355047.patch.b3057fce636d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355047#discussion_r1835770405
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -89,6 +89,10 @@ rustPlatform.buildRustPackage rec {
>      + lib.optionalString withSystemd ''
>        install -Dm0755 resources/niri-session -t $out/bin
>        install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/lib/systemd/user
> +    ''
> +    + lib.optionalString withDinit ''
> +      install -Dm0755 resources/niri-session -t $out/bin

if `withSystemd = true` and `withDinit = true`, then this will be installed twice. It doesn't really matter, since it'll just be overwritten with an identical file (and this case is probably quite rare anyway, you'd generally want to build with just one, though they are not mutually exclusive). [maybe merge them?](https://github.com/sodiboo/niri-flake/blob/3dafb3bf5e23ee2aa3f24aad6bff300df7311558/flake.nix#L161-L164)
