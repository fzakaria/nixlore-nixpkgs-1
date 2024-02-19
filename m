From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor icu and init 74.2
Date: Mon, 19 Feb 2024 13:03:31 +0000
Message-ID: <289814.c1952408761@nixpkgs.nixlore.dev>
In-Reply-To: <289814@nixpkgs.nixlore.dev>
References: <289814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289814#issuecomment-1952408761
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've corrected the `hash` for `icu66` and checked the other hashes using:

```sh
grep version\ = pkgs/development/libraries/icu/default.nix > versions.txt
for v in $(cut -d'"' -f2 versions.txt); do \
  print "version = \"$v\";"
  nix-prefetch-url https://github.com/unicode-org/icu/releases/download/release-${v/./-}/icu4c-${v/./_}-src.tgz \
  | xargs nix hash to-sri --type sha256
  print
done 2>/dev/null
```

and then manually comparing output with the SRI 'hash' in `icu/default.nix`.
Is the derivation hash for `icu66` now unchanged, @7c6f434c ?

During my checks I noticed that the URL (http://bugs.icu-project.org/trac/changeset/39484?format=diff) for the `icu58` patch is no longer valid. It seems upstream has replace trac with Jira. Does this need to be addressed too or is the patch cached in Nix using the original `sha256`?
