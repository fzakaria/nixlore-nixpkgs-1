From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Mon, 15 Jan 2024 15:27:18 +0000
Message-ID: <277534.rc1452511420@nixpkgs.nixlore.dev>
In-Reply-To: <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1452511420
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -58,24 +58,114 @@ Variant of `runCommand` that forces the derivation to be built locally, it is no
> [...]
> +
> +# remember to tack on "/share/my-file" to the derivation path when
> +# using it elsewhere.
> +
> +writeShellScript "evaluate-my-file.sh" ''
> +  cat ${my-file}/share/my-file
> +'';
> +```

````suggestion

If the derivation destination is a directory...
```nix

my-file = writeTextFile {
  name = "my-file";
  text = ''
    Contents of File
  '';
  destination = "/share/my-file";
}

writeShellScript "evaluate-my-file.sh" ''
  cat ${my-file}/share/my-file
'';
```
::: {.note}
Remember to tack on "/share/my-file" to the derivation path when using it elsewhere.
:::
````

We should remove prose from code-blocks.
