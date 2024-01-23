From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.17.0 -> 0.84.0
Date: Tue, 23 Jan 2024 11:47:15 +0000
Message-ID: <282699.r1838553215@nixpkgs.nixlore.dev>
In-Reply-To: <282699@nixpkgs.nixlore.dev>
References: <282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282699#pullrequestreview-1838553215
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this @happysalada! You have forgotten to include the updated `Cargo.lock` in this PR but I reproduced your npm dep issue locally after manually updating the lock file. I put a comment with the correct paths that will get your build going. However I'm still unable to build due to linking issues with RocksDB:
```
error: builder for '/nix/store/2gj7b1ajszr3fng0kmprgvj8zab43rs8-materialize-0.84.0.drv' failed with exit code 101;
       last 10 log lines:
       >           /build/cargo-vendor-dir/rocksdb-0.21.0/src/write_buffer_manager.rs:113: undefined reference to `rocksdb_write_buffer_manager_memory_usage'
       >           /nix/store/xdqs45iclhp9dz8zz9pvn5zivjbhid1a-binutils-2.40/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/debug/deps/librocksdb-48d193e1b7146038.rlib(rocksdb-48d193e1b7146038.rocksdb.223e1bdca97038a7-cgu.06.rcgu.o): in function `<rocksdb::write_buffer_manager::WriteBufferManager>::buffer_size':
       >           /build/cargo-vendor-dir/rocksdb-0.21.0/src/write_buffer_manager.rs:123: undefined reference to `rocksdb_write_buffer_manager_buffer_size'
       >           collect2: error: ld returned 1 exit status
```
