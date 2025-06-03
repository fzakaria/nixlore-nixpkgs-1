From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Tue, 03 Jun 2025 01:23:43 +0000
Message-ID: <368929.c2933046934@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2933046934
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and squashed it without platforms. Let me know if I should restore them. Otherwise I believe this is ready to be merged! I ran a basic test and saw that the optional internal lighting wallet syncs up with the network graph
```
{"level":"info","line":715,"log_type":"LDK-node","module_path":"ldk_node::chain","msg":"Sync of on-chain wallet finished in 1311ms.","time":"2025-06-02T18:20:34-07:00"}
```
In case you want to test a build, here's my copypasta for that:

## Testing
```sh
nom-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
export AUTO_LINK_ALBY_ACCOUNT=false
export WORK_DIR=/tmp/albyhub
export DATABASE_URI=/tmp/albyhub/nwc.db
export PORT=8099
export LDK_LOG_LEVEL=2
export LOG_LEVEL=5
rm -rf /tmp/albyhub
mkdir -p /tmp/albyhub
./result/bin/albyhub
```
* Run albyhub
* Open [localhost:8099](http://localhost:8099) and try to create a wallet
