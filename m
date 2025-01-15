From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Wed, 15 Jan 2025 17:43:56 +0000
Message-ID: <373494.c2593571209@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2593571209
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's wait for #373536 to be merged then we can update master and rebase your branch atop it.

My PR was merged (#373536) and your maintainers entry was merged (#373489), so we can build on them!

### Bring your branch up to date

```sh
git checkout master
git fetch upstream master
git checkout cursor-add-platforms
git rebase master
```
You will get some merge conflicts in this file. You'll fix them as we reorganize the file.

### Integrate your changes

1. Copy the Darwin URLs into `sources`. Notice that I've called `fetchurl` for the two linux ones -- you need `fetchurl` for the automatic update mechanism to work.
2. Copy your Darwin install script into the `let`  block as something like:
```sh
darwinInstallPhase = ''
      runHook preInstall
      mkdir -p $out/Applications
      cp -r *.app $out/Applications/
      runHook postInstall
'';
```
3. Likewise, add `darwinUnpackPhase` with the code to unpack the `.dmg` file.
4. Inside the `mkDerivation` block, edit installPhase: `installPhase = ${if stdenvNoCC.isDarwin then dmgInstall else appimageInstall};` and likewise for `src`.
5. Add the two Darwin types to the list of supported systems
6. Inside the update script:
  a. Add lines to get the Darwin filename and version
  b. If the versions don't match, exit
  c. Add a line to extract the Darwin partial URL (You should be able to copy the linux one)
  d. Fill in the if/elseif chain for your two darwin platforms
7. Add yourself as a maintainer
8. Clean up any remaining conflicts.
