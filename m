From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mindustry: mark broken on aarch64-linux as well
Date: Sun, 17 Nov 2024 22:07:05 +0000
Message-ID: <356820.patch.4d0e8b4ebca1@nixpkgs.nixlore.dev>
In-Reply-To: <356820@nixpkgs.nixlore.dev>
References: <356820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356820/commits/4d0e8b4ebca1bf2ce64a312cbe98d994c9dc70fd
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never seems to have built properly on aarch64-linux.
At least not the client program.

    [apply] soloud/src/filter/soloud_fftfilter.cpp added as soloud/src/filter/soloud_fftfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_flangerfilter.cpp added as soloud/src/filter/soloud_flangerfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_freeverbfilter.cpp added as soloud/src/filter/soloud_freeverbfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_lofifilter.cpp added as soloud/src/filter/soloud_lofifilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_robotizefilter.cpp added as soloud/src/filter/soloud_robotizefilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_waveshaperfilter.cpp added as soloud/src/filter/soloud_waveshaperfilter.o doesn't exist.
    [apply] Executing 'g++' with arguments:
    [apply] '-DWITH_MINIAUDIO'
    [apply] '-c'
    [apply] '-Wall'
    [apply] '-O2'
    [apply] '-mfpmath=sse'
    [apply] '-msse'
    [apply] '-fmessage-length=0'
    [apply] '-m64'
    [apply] '-fPIC'
    [apply] '-Ijni-headers'
    [apply] '-Ijni-headers/linux'
    [apply] '-I.'
    [apply] '-Isoloud/include'
    [apply] '/build/Arc/arc-core/jni/arc_audio_Soloud.cpp'
    [apply] '-o'
    [apply] '/build/Arc/arc-core/build/target/native/linux64/arc_audio_Soloud.o'
    [apply]
    [apply] The ' characters around the executable and arguments are
    [apply] not part of the command.
    [apply] g++: error: unrecognized command-line option '-mfpmath=sse'
    [apply] g++: error: unrecognized command-line option '-msse'
    [apply] g++: error: unrecognized command-line option '-m64'

BUILD FAILED
/build/Arc/arc-core/jni/build-linux64.xml:122: apply returned: 1
        at org.apache.tools.ant.taskdefs.ExecTask.runExecute(ExecTask.java:675)
        at org.apache.tools.ant.taskdefs.ExecuteOn.runExec(ExecuteOn.java:410)
        at org.apache.tools.ant.taskdefs.ExecTask.execute(ExecTask.java:527)
        at org.apache.tools.ant.UnknownElement.execute(UnknownElement.java:299)
        at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
        at java.base/java.lang.reflect.Method.invoke(Method.java:580)
        at org.apache.tools.ant.dispatch.DispatchUtils.execute(DispatchUtils.java:99)
        at org.apache.tools.ant.Task.perform(Task.java:350)
        at org.apache.tools.ant.Target.execute(Target.java:449)
        at org.apache.tools.ant.Target.performTasks(Target.java:470)
        at org.apache.tools.ant.Project.executeSortedTargets(Project.java:1401)
        at org.apache.tools.ant.Project.executeTarget(Project.java:1374)
        at org.apache.tools.ant.helper.DefaultExecutor.executeTargets(DefaultExecutor.java:41)
        at org.apache.tools.ant.Project.executeTargets(Project.java:1264)
        at org.apache.tools.ant.Main.runBuild(Main.java:818)
        at org.apache.tools.ant.Main.startAnt(Main.java:223)
        at org.apache.tools.ant.launch.Launcher.run(Launcher.java:284)
        at org.apache.tools.ant.launch.Launcher.main(Launcher.java:101)

Total time: 0 seconds
---
 pkgs/by-name/mi/mindustry/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 998946c8eeb9..816c555ba374 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -281,6 +281,8 @@ stdenv.mkDerivation {
     ];
     platforms = lib.platforms.all;
     # TODO alsa-lib is linux-only, figure out what dependencies are required on Darwin
-    broken = enableClient && stdenv.hostPlatform.isDarwin;
+    broken =
+      enableClient
+      && (stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64));
   };
 }
