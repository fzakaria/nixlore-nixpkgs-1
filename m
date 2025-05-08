From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Thu, 08 May 2025 12:46:48 +0000
Message-ID: <404324.c2862933372@nixpkgs.nixlore.dev>
In-Reply-To: <404324@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#issuecomment-2862933372
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see an [update from 23 to 24](https://github.com/NixOS/nixpkgs/pull/393210/files) was recently merged.

`graalvm-ce` doesn't seem to have versioned packages. I know it's unfree, but I got it building and working again by replacing `graalvmPackages.graalvm-ce` with `graalvmPackages.graalvm-oracle_23`. I don't know what would be best here, since in that PR most packages which depend on `graalvm-ce` seem to continue working, so keeping old ce-versions around as is done with the JDK might not be worth it.

There might also be value in using whatever GraalVM we use for the native step as the JDK we use for gradle/kotlinc, so `jdk.version == graalvmDir.version`? Because currently, we depend on a JDK 24 for GraalVM, but JDK 21 for Gradle.
