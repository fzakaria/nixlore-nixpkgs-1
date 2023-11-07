From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: patch cpp_extension.py for Jetson support
Date: Tue, 07 Nov 2023 22:22:25 +0000
Message-ID: <266081.rc1385663400@nixpkgs.nixlore.dev>
In-Reply-To: <266081.patch.2a42503192f2@nixpkgs.nixlore.dev>
References: <266081@nixpkgs.nixlore.dev> <266081.patch.2a42503192f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266081#discussion_r1385663400
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -178,6 +181,10 @@ in buildPythonPackage rec {
>          'message(FATAL_ERROR "Found NCCL header version and library version' \
>          'message(WARNING "Found NCCL header version and library version'
>    ''
> +  # TODO(@connorbaker): Remove this patch after 2.1.0 lands.
> +  + lib.optionalString cudaSupport ''
> +    substituteInPlace torch/utils/cpp_extension.py --replace "'8.6', '8.9'" "'8.6', '8.7', '8.9'"

RE: readability

Maybe we could do with a `.patch` or

```bash
substituteInPlace torch/utils/cpp_extension.py \
  --replace \
    "'8.6', '8.9'" \
    "'8.6', '8.7', '8.9'"
```
