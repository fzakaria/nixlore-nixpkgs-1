From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 28 Jan 2024 10:59:02 +0000
Message-ID: <284010.rc1468820597@nixpkgs.nixlore.dev>
In-Reply-To: <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1468820597
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    curl
> +    pkg-config
> +    protobuf
> +    rustPlatform.bindgenHook
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild.xcrun

How do you take care of the requirement of the `metal` and `metallib` command line tools in the `gpui` crate for compiling the shaders? Trying to build this derivation leads to this error in the gpui crate for me:

```
  metal shader compilation failed:
  /nix/store/631pc3a7r1yi85ij11jczsk5frn50040-xcrun/bin/xcrun: line 42: exec: metal: not found
```
