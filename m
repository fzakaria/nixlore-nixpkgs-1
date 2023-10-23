From: "dverlan" <dverlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Mon, 23 Oct 2023 08:34:00 +0000
Message-ID: <262080.c1774690436@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1774690436
X-GitHub-Login: dverlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here - getting this error when trying to open terminal / github / etc. in intellij-idea (both community and ultimate)  via flake.nix that defines fhs

flake.nix file:
```
{
  # Flake.nix with FHSEnv to run idea-community so that github copilot plugin works
  # Made for SD class in IST, feel free to improve it
  # You can run idea-community by typing "nix run .#fhs_env" in the dev shell
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  
outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
          ];
        };
        apps.fhs_env = {
          type = "app";
          program = let drv = pkgs.buildFHSUserEnv {
            name = "idea-ultimate";
            targetPkgs = pkgs: ( with pkgs; [
              jetbrains.idea-ultimate
            ]);
            runScript = "idea-ultimate";
          }; in "${drv}/bin/idea-ultimate";
        };
      }
    );
}
```
Running this as:
```
cdc <folder with flake.nix>
nix develop
export NIXPKGS_ALLOW_UNFREE=1 && nix run .#fhs_env --impure &> /tmp/idea-run-log &
```
**Not** getting the "stack smashing detected" error when running idea without fhs - however this doesn't work for me for another reason, github copilot login is not working, so I am using a variation of [this](https://gist.github.com/creaaidev/a4e6b47d7f8199065fe87f22890d8028) workaround.

Example of stack trace:
```
2023-10-23 11:21:02,445 [   6323]   WARN - #git4idea.repo.GitUntrackedFilesHolder - *** stack smashing detected ***: terminated
com.intellij.openapi.vcs.VcsException: *** stack smashing detected ***: terminated
        at git4idea.commands.GitCommandResult.throwOnError(GitCommandResult.java:156)
        at git4idea.commands.GitCommandResult.getOutputOrThrow(GitCommandResult.java:145)
        at git4idea.index.GitIndexStatusUtilKt.getFileStatus(GitIndexStatusUtil.kt:84)
        at git4idea.repo.GitUntrackedFilesHolder.refreshFiles(GitUntrackedFilesHolder.java:351)
        at git4idea.repo.GitUntrackedFilesHolder.update(GitUntrackedFilesHolder.java:249)
        at com.intellij.util.ui.update.DisposableUpdate$1.doRun(DisposableUpdate.java:31)
        at com.intellij.openapi.progress.impl.CoreProgressManager.lambda$runProcess$2(CoreProgressManager.java:186)
        at com.intellij.openapi.progress.impl.CoreProgressManager.lambda$executeProcessUnderProgress$13(CoreProgressManager.java:604)
        at com.intellij.openapi.progress.impl.CoreProgressManager.registerIndicatorAndRun(CoreProgressManager.java:679)
        at com.intellij.openapi.progress.impl.CoreProgressManager.computeUnderProgress(CoreProgressManager.java:635)
        at com.intellij.openapi.progress.impl.CoreProgressManager.executeProcessUnderProgress(CoreProgressManager.java:603)
        at com.intellij.openapi.progress.impl.ProgressManagerImpl.executeProcessUnderProgress(ProgressManagerImpl.java:60)
        at com.intellij.openapi.progress.impl.CoreProgressManager.runProcess(CoreProgressManager.java:173)
        at com.intellij.openapi.progress.util.BackgroundTaskUtil.runUnderDisposeAwareIndicator(BackgroundTaskUtil.java:361)
        at com.intellij.openapi.progress.util.BackgroundTaskUtil.runUnderDisposeAwareIndicator(BackgroundTaskUtil.java:339)
        at com.intellij.util.ui.update.DisposableUpdate.run(DisposableUpdate.java:19)
        at com.intellij.util.ui.update.MergingUpdateQueue.execute(MergingUpdateQueue.java:350)
        at com.intellij.util.ui.update.MergingUpdateQueue.execute(MergingUpdateQueue.java:340)
        at com.intellij.util.ui.update.MergingUpdateQueue.doExecute(MergingUpdateQueue.java:297)
        at com.intellij.util.ui.update.MergingUpdateQueue.flush(MergingUpdateQueue.java:280)
        at com.intellij.util.ui.update.MergingUpdateQueue.run(MergingUpdateQueue.java:245)
        at com.intellij.util.concurrency.QueueProcessor.runSafely(QueueProcessor.java:249)
        at com.intellij.util.Alarm$Request.runSafely(Alarm.java:365)
        at com.intellij.util.Alarm$Request.run(Alarm.java:354)
        at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:539)
        at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
        at com.intellij.util.concurrency.SchedulingWrapper$MyScheduledFutureTask.run(SchedulingWrapper.java:272)
        at com.intellij.util.concurrency.BoundedTaskExecutor.doRun(BoundedTaskExecutor.java:248)
        at com.intellij.util.concurrency.BoundedTaskExecutor.access$200(BoundedTaskExecutor.java:28)
        at com.intellij.util.concurrency.BoundedTaskExecutor$1.executeFirstTaskAndHelpQueue(BoundedTaskExecutor.java:221)
        at com.intellij.util.ConcurrencyUtil.runUnderThreadName(ConcurrencyUtil.java:227)
        at com.intellij.util.concurrency.BoundedTaskExecutor$1.run(BoundedTaskExecutor.java:210)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1136)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:635)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:702)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:699)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:399)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:699)
        at java.base/java.lang.Thread.run(Thread.java:833)
```
