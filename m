From: "teehemkay" <teehemkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clj-kondo attempting to access graalvm-ce
Date: Wed, 22 Nov 2023 13:14:29 +0000
Message-ID: <269029.c1822750321@nixpkgs.nixlore.dev>
In-Reply-To: <269029@nixpkgs.nixlore.dev>
References: <269029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269029#issuecomment-1822750321
X-GitHub-Login: teehemkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm noticing a similar error when trying to build clojure-lsp or jet.

```
error: output '/nix/store/3c1pjrwjnfkb06abcs322nbn4a3mv2nj-clojure-lsp-2023.08.06-00.28.06' is not allowed to refer to the following paths:
         /nix/store/qlwc7ymlnafhw368vwwn4bbqcl06xqbc-graalvm-ce-21.0.1
error: 1 dependencies of derivation '/nix/store/bkhx8pdvay3k4h3sv5q7h4c9g72q8cxl-nix-shell-env.drv' failed to build
```

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - channels(kmabonzo): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

FWIW, the `host-os` above as returned by nix-info seems bogus: I'm running macOS Ventura 13.6.1
I'm using nix-darwin.
