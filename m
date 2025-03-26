From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Wed, 26 Mar 2025 08:26:44 +0000
Message-ID: <387010.c2753578341@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-2753578341
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails for me too (`nix build github:NuschtOS/nuschtpkgs/a776709fc2b9df6669fa5c1fa2ee4fcc56f53b93#valkey -Lv`):

```
valkey> !!! WARNING The following tests failed:
valkey> *** [err]: CLUSTER SLOT-STATS cpu-usec for blocking commands, unblocked on timeout. in tests/unit/cluster/slot-stats.tcl
valkey> Timeout waiting for blocked clients
valkey> *** [err]: AOF will open a temporary INCR AOF to accumulate data until the first AOFRW success when AOF is dynamically enabled in tests/integration/aof-multi-part.tcl
valkey> Expected 'file appendonly.aof.2.base.rdb seq 2 type b' to be equal to 'file appendonly.aof.1.base.rdb seq 1 type b' (context: type source line 125 file /build/source/tests/support/aofmanifest.tcl cmd {assert_equal [lindex $lines $i] [lindex $content $i]} proc ::assert_aof_manifest_content level 2)
valkey> Cleanup: may take some time... OK
```
