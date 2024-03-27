From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Wed, 27 Mar 2024 01:37:24 +0000
Message-ID: <296237.rc1540346047@nixpkgs.nixlore.dev>
In-Reply-To: <296237.patch.e87050dc70fd@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev> <296237.patch.e87050dc70fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#discussion_r1540346047
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -296,6 +297,30 @@ runTests {
> [...]
>  
> +  testMakeIncludePathWithPkgs = {
> +    expr = (makeIncludePath [
> +      { dev = { outPath = "/nix/store/bash"; }; }
> +      # lib.getOutput "dev" return out if "dev" is not found
> +      { out = { outPath = "/nix/store/openssl"; }; }
> +    ]);
> +    expected = "/nix/store/bash/include:/nix/store/openssl/include";

```suggestion
    expr = (makeIncludePath [
      # makeIncludePath preferably selects the "dev" output
      { dev.outPath = "/dev"; out.outPath = "/out"; outPath = "/default"; }
      # "out" is used if "dev" is not found
      { out.outPath = "/out"; outPath = "/default"; }
      # And it returns the derivation directly if there's no "out" either
      { outPath = "/default"; }
      # Same if the output is specified explicitly, even if there's a "dev"
      { dev.outPath = "/dev"; outPath = "/default"; outputSpecified = true; }
    ]);
    expected = "/dev/include:/out/include:/default/include:/default/include";
```

Ideally this would be made into a `getOutput` test, there's no need to test each of the `makeBinPath`, etc. like this individually. It's okay for now though, I take any testing over no testing :)
