From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_25.tests.pythonProtobuf: disable faulty test
Date: Mon, 20 May 2024 11:11:57 +0000
Message-ID: <312957.rc1606611008@nixpkgs.nixlore.dev>
In-Reply-To: <312957.rc1606596583@nixpkgs.nixlore.dev>
References: <312957@nixpkgs.nixlore.dev> <312957.rc1606596583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312957#discussion_r1606611008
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

Let's update the comment to reflect that, "Refers to a non-existent module 'google3'. Presumably an oversight". An issue upstream?
