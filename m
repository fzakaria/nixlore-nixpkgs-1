From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.6594
Date: Tue, 10 Dec 2024 14:05:20 +0000
Message-ID: <361077.r2492410992@nixpkgs.nixlore.dev>
In-Reply-To: <361077@nixpkgs.nixlore.dev>
References: <361077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361077#pullrequestreview-2492410992
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, your changes LGTM and the package works with .NET 8!

A few improvements and nits, but feel free to ignore if you think it's too unrealted:
- run nixfmt on the package.nix
- drop `--replace` as it is deprecated
```diff
-      --replace "CheckExitCode(\"/bin/bash" "CheckExitCode(\"${stdenv.shell}"
+      --replace-fail "CheckExitCode(\"/bin/bash" "CheckExitCode(\"${stdenv.shell}"
```
- remove `with lib;` from `meta`
- version checking
```diff

+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
  ```
- set `meta.mainProgram`
- add an update script
- remove `rec` next to `buildDotnetModule`

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
