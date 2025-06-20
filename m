From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: temurin-bin: cant load library from java.library.path
Date: Fri, 20 Jun 2025 13:20:12 +0000
Message-ID: <418203.c2991623375@nixpkgs.nixlore.dev>
In-Reply-To: <418203@nixpkgs.nixlore.dev>
References: <418203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418203#issuecomment-2991623375
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`apriltag/build/install/apriltagDev/linuxx86-64/lib/libopencv_java4100d.so` does not exists. Is it an intented state?
After making symlinks from `libopencv_java4100d.so` to `libopencv_java4100.so` and from `libopencv_java4100d.so.debug` to `libopencv_java4100d.so.debug`, I got a different message. So it actually tried to load `libopencv_java4100d.so`.

```
AprilTagDetectorTest > initializationError FAILED
    org.opentest4j.AssertionFailedError
        at app//edu.wpi.first.apriltag.AprilTagDetectorTest.beforeAll(AprilTagDetectorTest.java:41)

        Caused by:
        java.io.IOException: opencv_java4100d could not be loaded from path.
                attempted to load for platform /linux/x86-64/
        Last Load Error: 
        /src/apriltag/build/install/apriltagDev/linuxx86-64/lib/libopencv_java4100.so: libstdc++.so.6: cannot open shared object file: No such file or directory
        JVM Location: /nix/store/hga8nvd2vwzxk27wsivr0zy4hmwm1iqv-temurin-bin-17.0.14/bin/.java-wrapped
            at edu.wpi.first.util.RuntimeLoader.loadLibrary(RuntimeLoader.java:47)
            at edu.wpi.first.apriltag.AprilTagDetectorTest.beforeAll(AprilTagDetectorTest.java:39)
```
