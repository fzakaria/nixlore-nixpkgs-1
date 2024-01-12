From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Fri, 12 Jan 2024 18:10:42 +0000
Message-ID: <277534.rc1450778530@nixpkgs.nixlore.dev>
In-Reply-To: <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1450778530
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -58,24 +58,115 @@ Variant of `runCommand` that forces the derivation to be built locally, it is no
> [...]
> +
> +This will produce the desired result.  However, the following will not, it will fail because the store path is a directory, and is not the `my-file` file.
> +
> +```nix
> +writeShellScript "evaluate-my-file.sh" ''
> +  cat ${my-file}
> +'';
> +```

I think this whole explanation can be shortened:
- There's no need to show examples that will fail. The general expectation when people see a code example in the manual is that it describes something that works. If you want to display an example of something that doesn't work, put it inside a warning admonition, but I think it's not needed here.
- There's no need to educate the reader that derivations can be coerced to store paths and the details on that. This is outside the scope of this section of the manual.

My suggestion is to reword this in a way that reads more like:
"Some of these functions will put the resulting files in a directory inside the derivation output. If you need to refer to the resulting files somewhere else in Nix code, remember to append the path to the file, like in the following example:
```
```nix
my-file = writeTextFile {
  name = "my-file";
  text = ''Contents of File';
  destination = "/share/my-file";
}

# Somewhere else in the code. Note how we had to append /share/my-file to the path!
writeShellScript "evaluate-my-file.sh" ''
  cat ${my-file}/share/my-file
'';
```

See [this tutorial](https://nix.dev/tutorials/nix-language#derivations) for more details on how a derivation is coerced into a store path."
