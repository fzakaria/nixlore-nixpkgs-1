From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Hoarder
Date: Sun, 05 Jan 2025 23:29:47 +0000
Message-ID: <359226.c2571788457@nixpkgs.nixlore.dev>
In-Reply-To: <359226@nixpkgs.nixlore.dev>
References: <359226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359226#issuecomment-2571788457
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt at packaging this: https://github.com/NixOS/nixpkgs/compare/master...three:add-hoarder-app

I'm new to packaging things in nixpkgs so not sure what the standards are for an app like this. So far the basic functionality works with the following, albeit there's errors in the console,

```sh
git clone --branch add-hoarder-app https://github.com/three/nixpkgs.git
nix build .#hoarder

export DATA_DIR=/tmp/test-data-dir
mkdir $DATA_DIR
export NEXTAUTH_SECRET=deadbeefdeadbeefdeadbeef

./result/lib/hoarder/migrate

./result/lib/hoarder/start-workers & sleep 1
./result/lib/hoarder/start-web

# App available at http://localhost:3000/
```

~~I was unable to get the cli to work -- `./result/lib/hoarder/bin/hoarder-cli` fails with an error about property access on undefined~~ (this has been fixed)

~~When I get the time I'll try to put more work into this and open a PR~~

Update: The PR is up and in (imo) good shape! **Would appreciate any reviews!**

https://github.com/NixOS/nixpkgs/pull/374312
