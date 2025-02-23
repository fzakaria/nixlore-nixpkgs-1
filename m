From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sun, 23 Feb 2025 01:44:51 +0000
Message-ID: <384150.rc1966647347@nixpkgs.nixlore.dev>
In-Reply-To: <384150.rc1966447421@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.rc1966447421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1966647347
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -173,6 +178,10 @@ stdenv.mkDerivation rec {
>      unixODBC
>      libdeflate
>      opencascade-occt
> +    protobuf

It definitely needs the runtime lib, I grepped the code. Fortunately it looks like the protobuf package sets up a hook, so the host-native protoc seems to be explicitly set by nature of adding it to buildInputs:

```
-GNinja [...] -DProtobuf_PROTOC_EXECUTABLE=/nix/store/ivbs25cdr9mhfrzvamiq824c6xadxsn8-protobuf-29.3/bin/protoc
```

The KiCad cmake config honors `Protobuf_PROTOC_EXECUTABLE`.
