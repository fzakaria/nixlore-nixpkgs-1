From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make parent dir available in fileset.fileFilter
Date: Tue, 23 Apr 2024 21:27:04 +0000
Message-ID: <306371.c2073486031@nixpkgs.nixlore.dev>
In-Reply-To: <306371@nixpkgs.nixlore.dev>
References: <306371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306371#issuecomment-2073486031
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading https://github.com/NixOS/nixpkgs/issues/269504 a little more closely you gave this example:

```
lib.fileset.fileFilter (file:
  head file.components == ".git"
) ./.
```

I see how that is very wasteful, but that is a very different situation that my example - I am already in a situation where it makes sense to use fileFilter (thus paying the performance penalty).

This is the full example of how I'm using this:

```nix
  fileSetForCrate = fileset.toSource {
    root = ../..;
    fileset = fileset.fileFilter (file:
      file.name == "Cargo.toml"
        || file.name == "Cargo.lock"
        || file.name == "main.rs"
        || file.name == "lib.rs"
        || file.name == "build.rs"
        # Include bin/*.rs, examples/*.rs, and benches/*.rs to make Cargo happy
        || (file.hasExt "rs" && (pkgs.lib.hasSuffix  "bin" (toString file.dir)))
        || (file.hasExt "rs" && (pkgs.lib.hasSuffix  "examples" (toString file.dir)))
        || (file.hasExt "rs" && (pkgs.lib.hasSuffix  "benches" (toString file.dir)))
      ) ../..;
  };
  ```
