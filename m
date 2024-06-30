From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sun, 30 Jun 2024 15:59:14 +0000
Message-ID: <323617.c2198606159@nixpkgs.nixlore.dev>
In-Reply-To: <323617@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#issuecomment-2198606159
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR created as _Draft_, because although application is working, some features don't seem to work.

For example, reference creation (typing `((` in a document), triggers the following errors (seen in the logs):

```
siyuan-start[637985]: E 2024/06/30 15:55:55 block_ref_query.go:363: sql query failed: no such table: refs
siyuan-start[637985]: E 2024/06/30 15:55:56 database.go:1386: exec database stmt [DELETE FROM spans WHERE root_id =?] failed: no such table: spans
siyuan-start[637985]:       github.com/siyuan-note/siyuan/kernel/sql.execStmtTx(0xc001367700, {0x224d452, 0x22}, {0xc000055428?, 0x1e92920?, 0x8?})
siyuan-start[637985]:             github.com/siyuan-note/siyuan/kernel/sql/database.go:1386 +0x10d
siyuan-start[637985]:     github.com/siyuan-note/siyuan/kernel/sql.deleteSpansByRootID(...)
siyuan-start[637985]:             github.com/siyuan-note/siyuan/kernel/sql/database.go:1047
siyuan-start[637985]:     github.com/siyuan-note/siyuan/kernel/sql.upsertTree(0xc001367700, 0xc00143c160, 0xc001536d20)
siyuan-start[637985]:             github.com/siyuan-note/siyuan/kernel/sql/upsert.go:443 +0x755
siyuan-start[637985]:     github.com/siyuan-note/siyuan/kernel/sql.execOp(0xc00043c340, 0xc001367700, 0x21917a1?)
siyuan-start[637985]:             github.com/siyuan-note/siyuan/kernel/sql/queue.go:169 +0x188
siyuan-start[637985]:     github.com/siyuan-note/siyuan/kernel/sql.FlushQueue()
siyuan-start[637985]:             github.com/siyuan-note/siyuan/kernel/sql/queue.go:135 +0x41b
siyuan-start[637985]:     reflect.Value.call({0x1e72560?, 0x230b6a0?, 0x0?}, {0x218edd0, 0x4}, {0x409ffa0, 0x0, 0xc0005c7860?})
siyuan-start[637985]:             reflect/value.go:596 +0xca6
siyuan-start[637985]:     reflect.Value.Call({0x1e72560?, 0x230b6a0?, 0xc0015e9fd0?}, {0x409ffa0?, 0xc001565050?, 0x29841c0?})
siyuan-start[637985]:             reflect/value.go:380 +0xb9
siyuan-start[637985]:     github.com/siyuan-note/siyuan/kernel/task.execTask.func1()
siyuan-start[637985]:             github.com/siyuan-note/siyuan/kernel/task/queue.go:222 +0x38
siyuan-start[637985]:     created by github.com/siyuan-note/siyuan/kernel/task.execTask in goroutine 53
siyuan-start[637985]:             github.com/siyuan-note/siyuan/kernel/task/queue.go:221 +0x365
siyuan-start[637985]:     
siyuan-start[637985]: E 2024/06/30 15:55:56 queue.go:137: queue operation [upsert] failed: no such table: spans
```
