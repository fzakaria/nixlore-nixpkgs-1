From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: add a smoke test
Date: Thu, 11 Apr 2024 02:31:27 +0000
Message-ID: <302949.rc1560364298@nixpkgs.nixlore.dev>
In-Reply-To: <302949.patch.46f5689c73b2@nixpkgs.nixlore.dev>
References: <302949@nixpkgs.nixlore.dev> <302949.patch.46f5689c73b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302949#discussion_r1560364298
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -155,11 +155,37 @@ let
> [...]
> +    #include <iostream>
> +    std::cout << "hello world" << std::endl
> +    EOF
> +    )
> +
> +    echo "$output" | grep -q "Type C++ code and press enter to run it"
> +    echo "$output" | grep -q "hello world"
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck

    output=$($out/bin/cling <<EOF
    #include <iostream>
    std::cout << "hello world" << std::endl
    EOF
    )

    echo "$output" | grep -q "Type C++ code and press enter to run it"
    echo "$output" | grep -q "hello world"

    runHook postCheck
  '';
```
