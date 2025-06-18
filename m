From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: Prevent lock file creation in with-extensions directory
Date: Wed, 18 Jun 2025 20:05:59 +0000
Message-ID: <415412.c2985546738@nixpkgs.nixlore.dev>
In-Reply-To: <415412@nixpkgs.nixlore.dev>
References: <415412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415412#issuecomment-2985546738
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, if someone wants to look into how to maybe solve this in a better way, then here is the relevant callstack:
```
Unable to write to lock file:  /nix/store/vv64x05g7mk84y4qmq8lc4w9j272ppyy-ghidra-firmware-utils-2024.04.20/lib/ghidra/Ghidra/Extensions/ghidra-firmware-utils/data/uefi__x64.gdt.lock

Read-only file system
java.io.IOException: Read-only file system
	at java.base/java.io.UnixFileSystem.createFileExclusively0(Native Method)
	at java.base/java.io.UnixFileSystem.createFileExclusively(UnixFileSystem.java:258)
	at java.base/java.io.File.createNewFile(File.java:1045)
	at ghidra.framework.store.local.LockFile.createLockFileNoWait(LockFile.java:447)
	at ghidra.framework.store.local.LockFile.createLock(LockFile.java:379)
	at ghidra.framework.store.db.PackedDatabase.lock(PackedDatabase.java:464)
	at ghidra.framework.store.db.PackedDatabaseCache.getCachedDB(PackedDatabaseCache.java:339)
	at ghidra.framework.store.db.PackedDatabase.getPackedDatabase(PackedDatabase.java:283)
	at ghidra.program.database.data.DataTypeManagerDB.<init>(DataTypeManagerDB.java:284)
	at ghidra.program.model.data.StandAloneDataTypeManager.<init>(StandAloneDataTypeManager.java:192)
	at ghidra.program.model.data.FileDataTypeManager.<init>(FileDataTypeManager.java:74)
	at ghidra.program.model.data.FileDataTypeManager.openFileArchive(FileDataTypeManager.java:219)
	at ghidra.app.plugin.core.datamgr.archive.FileArchive.<init>(FileArchive.java:55)
	at ghidra.app.plugin.core.datamgr.archive.DataTypeManagerHandler.openArchive(DataTypeManagerHandler.java:450)
	at ghidra.app.plugin.core.datamgr.archive.DataTypeManagerHandler.openArchive(DataTypeManagerHandler.java:521)
	at ghidra.app.plugin.core.datamgr.DataTypeManagerPlugin.openDataTypeArchive(DataTypeManagerPlugin.java:557)
	at UEFIHelper.loadDataTypeLibrary(UEFIHelper.java:83)
	at UEFIHelper.run(UEFIHelper.java:474)
	at ghidra.app.script.GhidraScript.executeNormal(GhidraScript.java:405)
	at ghidra.app.script.GhidraScript.doExecute(GhidraScript.java:260)
	at ghidra.app.script.GhidraScript.execute(GhidraScript.java:238)
	at ghidra.app.plugin.core.script.RunScriptTask.run(RunScriptTask.java:47)
	at ghidra.util.task.Task.monitoredRun(Task.java:134)
	at ghidra.util.task.TaskRunner.lambda$startTaskThread$0(TaskRunner.java:106)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
	at java.base/java.lang.Thread.run(Thread.java:1583)
```
