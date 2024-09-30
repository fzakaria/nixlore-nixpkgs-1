From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 30 Sep 2024 13:27:03 +0000
Message-ID: <339197.c2383193504@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2383193504
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some more bad news, the x86_64-darwin build of `nextflow` itself fails. I also verified it on a real Darwin machine:

```
> Task :packOne FAILED
Attempt to copy /private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/modules/nextflow/build/libs/nextflow-24.08.0-edge-one.jar to /var/empty/.nextflow/framework/24.08.0-edge/nextflow-24.08.0-edge-one.jar using NIO Channels failed due to 'failed to create the parent directory for /var/empty/.nextflow/framework/24.08.0-edge/nextflow-24.08.0-edge-one.jar'.  Falling back to streams.
FAILURE: Build failed with an exception.
* Where:
Script '/private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/packing.gradle' line: 97
* What went wrong:
Execution failed for task ':packOne'.
> Failed to copy /private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/modules/nextflow/build/libs/nextflow-24.08.0-edge-one.jar to /var/empty/.nextflow/framework/24.08.0-edge/nextflow-24.08.0-edge-one.jar due to java.nio.file.NoSuchFileException /var/empty/.nextflow/framework/24.08.0-edge/nextflow-24.08.0-edge-one.jar
```

And on Hydra the `nextflow` package doesn't fail to build (that's because it is much easier to build an FHS environment). Meaning this will be apparent for Darwin users. I really want to help and merge this, but I have no idea what are the chances that this package is used by some Darwin users, that will be annoyed to find out a change has broken their package.
