From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: split fetch-deps script to new file
Date: Thu, 11 Jul 2024 20:01:39 +0000
Message-ID: <316362.rc1674621479@nixpkgs.nixlore.dev>
In-Reply-To: <316362.rc1674555432@nixpkgs.nixlore.dev>
References: <316362@nixpkgs.nixlore.dev> <316362.rc1674555432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316362#discussion_r1674621479
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh
> @@ -0,0 +1,110 @@
> +@shell@

```
In [...]/nixos/modules/system/boot/stage-1-init.sh line 1:
#! @shell@
^-- SC1008 (error): This shebang was unrecognized. ShellCheck only supports sh/bash/dash/ksh/'busybox sh'. Add a 'shell' directive to specify.
^--------^ SC2239 (error): Ensure the shebang uses an absolute path to the interpreter.
```

I think you just need to add `# shellcheck shell=bash` on the next line to suppress it.  This will likely also help it check more accurately than if it couldn't find a shebang at all.
