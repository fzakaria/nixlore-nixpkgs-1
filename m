From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clj-kondo attempting to access graalvm-ce
Date: Wed, 22 Nov 2023 16:51:36 +0000
Message-ID: <269029.c1823138349@nixpkgs.nixlore.dev>
In-Reply-To: <269029@nixpkgs.nixlore.dev>
References: <269029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269029#issuecomment-1823138349
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada would it be enough to add the following to the clj-kondo package?
> 
> ```nix
> postInstall = ''
>   remove-references-to -t ${graalvmDrv} $out/bin/${executable}
> '';
> ```

I actually don't know, ideally you need to check why the binary is having references to the GraalVM derivation to make sure if this is safe or not.

To do so you can remove the `disallowedReferences`, build a binary, run `strings ./result/bin/clojure-lsp` and check the reason.
