From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should we reduce Agda closure size by 4.4 GiB by unbundling libHSAgda.a and GHC?
Date: Wed, 31 Jan 2024 12:10:14 +0000
Message-ID: <285261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285261
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the standard library, cubical and categories, agdaWithPackages has a closure size of about 4.9 GiB ([full closure info here](https://github.com/NixOS/nixpkgs/files/14111446/agda-closure-size.txt)):

```
$ nix path-info --size --closure-size --recursive /nix/store/jnniclsy557w9n0lnj8vdbpysagkfqsc-agdaWithPackages-2.6.4.1
[...]
/nix/store/jnniclsy557w9n0lnj8vdbpysagkfqsc-agdaWithPackages-2.6.4.1 1080      5104341536
```

Among the larger culprits are 600 MiB of libHSAgda-[...].a and GHC itself.

Personally I'm using https://github.com/iblech/agdapad/blob/master/backend/slim-agda.nix where I zero out the dependence on GHC and just fetch the Agda binary. I've been using this for years and never encountered any problems.

Should we incorporate something like this in nixpkgs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285261
