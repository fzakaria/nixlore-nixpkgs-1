From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 08 Jun 2024 10:29:48 +0000
Message-ID: <317959.c2155980316@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2155980316
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
grep -r '${meta.description}' pkgs
```

`epgstation`, `mirakurun`, `pysolfc`, `quark-goldleaf` all have `${meta.description}` in their .nix files, so the derivation changes when the description changes.

```
grep -r 'comment = meta.description' pkgs
```

At least the following of the changed-derivation-list above have `comment = meta.description`:

`camunda-modeler`, `gitnuro`, `gomuks`, `hdfview`, `hyperrogue`, `isabelle`, `koodo-reader`, `kuro`, `leo-editor`, `liana`, `lorien`, `lumafly`, `marble-marcher-ce`, `micropad`, `opensupaplex`, `popcorntime`, `quark-goldleaf`, `subtitleedit`, `supersonic`, `transgui`, `vis`, `webcord`

There are probably more patterns to look for in other changed derivations.

I would suggest to create a separate PR to fix those with changed derivations first. This is a very limited list which should be manageable to review. Then proceed with this PR, with the goal of having 0 packages changed in here.

Edit: One more pattern is `genericName = meta.description`
