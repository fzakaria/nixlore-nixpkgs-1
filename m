From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sat, 11 Jan 2025 23:26:15 +0000
Message-ID: <364362.rc1912296115@nixpkgs.nixlore.dev>
In-Reply-To: <364362.patch.47194d73ca69@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.patch.47194d73ca69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1912296115
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -259,6 +244,7 @@ effectiveStdenv.mkDerivation rec {
>    };
>  
>    meta = with lib; {
> +    broken = effectiveStdenv.isDarwin; # protoc executable was not found

FYI: I got onnxruntime to compile on macOS (aarch64-darwin) by adding the following to `cmakeFlags`:

```nix
    "-DONNX_CUSTOM_PROTOC_EXECUTABLE=${protobuf_21}/bin/protoc"
```

(Disclaimer: I didn't test the build product afterwards, as I require it only as a build dependency of another package.)
