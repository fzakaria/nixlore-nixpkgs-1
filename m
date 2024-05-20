From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_25.tests.pythonProtobuf: disable faulty test
Date: Mon, 20 May 2024 10:55:44 +0000
Message-ID: <312957.rc1606596583@nixpkgs.nixlore.dev>
In-Reply-To: <312957.patch.5b84606d50d1@nixpkgs.nixlore.dev>
References: <312957@nixpkgs.nixlore.dev> <312957.patch.5b84606d50d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312957#discussion_r1606596583
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -104,6 +104,8 @@ buildPythonPackage {
>      #   https://github.com/protocolbuffers/protobuf/commit/5abab0f47e81ac085f0b2d17ec3b3a3b252a11f1
>      #
>      "google/protobuf/internal/generator_test.py"
> +  ] ++ lib.optionals (lib.versionAtLeast protobuf.version "25") [
> +    "minimal_test.py" # ModuleNotFoundError: No module named 'google3'

Is it the interpretation that `google3` is a package that comes with upb?
