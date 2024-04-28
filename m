From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use nativeBuildInputs in .fetchedMavenDeps as well
Date: Sun, 28 Apr 2024 08:22:41 +0000
Message-ID: <304497.c2081388754@nixpkgs.nixlore.dev>
In-Reply-To: <304497@nixpkgs.nixlore.dev>
References: <304497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304497#issuecomment-2081388754
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so here is my report on the potentially changed hashes:

I ran this command:

```
nix build --rebuild .#keycloak.plugins.keycloak-metrics-spi.fetchedMavenDeps
dirname $(git grep -l '\.buildMavenPackage rec {' pkgs/ ) | \
  grep -v keycloak | \
  awk -F/ '{print $NF".fetchedMavenDeps"}' | while read a; do \
  nix build --rebuild .#"$a"
done
```

**With, and without my patch**, I get the same output:

![image](https://github.com/NixOS/nixpkgs/assets/10998835/11de83b8-b632-4a81-923c-a85909f9103f)

Sorry for the screenshot, I ran this on a server with good internet connection to speed things up.

I found a few more attributes by `grep`ing `buildMavenPackage {`:

```
nix build --keep-going --rebuild .#{s3proxy,openrefine,forge-mtg,certificate-ripper.src}.fetchedMavenDeps
```

And the above reported no hash mismatch.

-----

In general, I think that when an FOD builder is implemented in Nixpkgs, we should be able to be confident enough that it is not sensitive to such changes in `nativeBuildInputs`, i.e that it is deterministic. After the tests I ran above, I think that `buildMavenPackage` is somewhat sensitive to certain changes I can't yet put my finger on, but not to the change I propose here. Hence I feel confident in merging this.
