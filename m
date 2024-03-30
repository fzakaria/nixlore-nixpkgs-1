From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 00:44:33 +0000
Message-ID: <299618.c2027848776@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2027848776
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I pushed a commit which moves the current system over to a JSON-based lockfile format.

Now there are several questions that might come up:
- do we put the dependencies in non-top level list/set in the lockfile? (`dependencies` in this case)
  - if yes, should we also introduce a `lockfileFormat` versioning number
- should the lockfile be `{pname: { version, sha256 }, ...}` or `[ { pname, version, sha256 } ... ]`
- at which point should the lockfile be read?
  - do we just take in a path to the lockfile and read it internally
    - this is more obvious, easier for the user of the builder
  - or do we require user to manually call `lib.importJSON`
    - not that obvious
    - the user could append extra dependencies using nix, which would get rid of the current need for `extraDubDeps` and non-internal usages of `makeDubDep`
      - though something like `extraDubDeps` might be needed in the future if we want to use a non-zip source
- should the file even be JSON?
  - it could be just a nix file instead, but not what it was before (we'd do the mapping internally, like with JSON)
    - not really necessary, would still need to call `import`
