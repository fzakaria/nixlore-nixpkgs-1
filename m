From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use nativeBuildInputs in .fetchedMavenDeps as well
Date: Sat, 27 Apr 2024 19:47:44 +0000
Message-ID: <304497.c2081163587@nixpkgs.nixlore.dev>
In-Reply-To: <304497@nixpkgs.nixlore.dev>
References: <304497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304497#issuecomment-2081163587
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I ran this command:

```
nix build --rebuild -Lf. \
  $(dirname $(git grep -l '\.buildMavenPackage rec {' pkgs/ ) | \grep -v keycloak | awk -F/ '{print $NF".fetchedMavenDeps"}')
