From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sun, 23 Feb 2025 08:36:36 +0000
Message-ID: <384150.rc1966710601@nixpkgs.nixlore.dev>
In-Reply-To: <384150.rc1966447421@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.rc1966447421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1966710601
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -173,6 +178,10 @@ stdenv.mkDerivation rec {
>      unixODBC
>      libdeflate
>      opencascade-occt
> +    protobuf

Thanks, after reading through https://github.com/NixOS/nixpkgs/pull/370155 I see now that the hook handles passing the build `protobuf` correctly under the hood. Sorry for misleading you initially.
AFAICT the cross-friendly was to pass `protobuf` now is to just add it to `buildInputs`.
