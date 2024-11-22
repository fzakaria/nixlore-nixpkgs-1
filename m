From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: Log message about missing libudev
Date: Fri, 22 Nov 2024 16:11:41 +0000
Message-ID: <358166.c2494121226@nixpkgs.nixlore.dev>
In-Reply-To: <358166@nixpkgs.nixlore.dev>
References: <358166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358166#issuecomment-2494121226
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick GitHub code search: the origin of the error seems to be the [oshi library](https://github.com/oshi/oshi/blob/756b6bf3c175dc3393efdea6a84792b6cdda64d5/oshi-core/src/main/java/oshi/hardware/platform/linux/LinuxHWDiskStore.java#L151). It uses the [`Udev` class](https://github.com/oshi/oshi/blob/756b6bf3c175dc3393efdea6a84792b6cdda64d5/oshi-core/src/main/java/oshi/software/os/linux/LinuxOperatingSystem.java#L86-L87) from [JNA](https://github.com/java-native-access/jna/blob/9e1e3776633cf7922a223d1ab0f23cbad11e66bf/contrib/platform/src/com/sun/jna/platform/linux/Udev.java#L37).

At this point, I’m not sure how to ensure JNA can locate the library.
