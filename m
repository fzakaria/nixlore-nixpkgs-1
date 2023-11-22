From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clj-kondo attempting to access graalvm-ce
Date: Wed, 22 Nov 2023 15:26:53 +0000
Message-ID: <269029.c1822985210@nixpkgs.nixlore.dev>
In-Reply-To: <269029@nixpkgs.nixlore.dev>
References: <269029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269029#issuecomment-1822985210
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm noticing a similar error when trying to build clojure-lsp or jet.
> 
> ```
> error: output '/nix/store/3c1pjrwjnfkb06abcs322nbn4a3mv2nj-clojure-lsp-2023.08.06-00.28.06' is not allowed to refer to the following paths:
>          /nix/store/qlwc7ymlnafhw368vwwn4bbqcl06xqbc-graalvm-ce-21.0.1
> error: 1 dependencies of derivation '/nix/store/bkhx8pdvay3k4h3sv5q7h4c9g72q8cxl-nix-shell-env.drv' failed to build
> ```

This is probably caused by this line: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-graalvm-native-image/default.nix#L65.

The reason we have it is to avoid having packages depending on `graalvm-ce` derivation itself (that is quite big). We could remove the `disallowedReferences` but the ideal fix is to identify what GraalVM is linking in the final derivations and remove the reference, e.g.: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/babashka/default.nix#L46.
