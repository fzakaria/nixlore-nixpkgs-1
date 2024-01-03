From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 03 Jan 2024 06:39:33 +0000
Message-ID: <262152.c1874910413@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1874910413
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not because patching Bazel to apply patchelf on downloaded tarballs is an heavy change, and probably unexpected by users.

There is however a fix for that issue which relies on using a local Java toolchain and recompiling ijar from sources. The core parameters are in the hardcoded bazelrc file near the top of the nix file.

Ensure you have JAVA_HOME set, and use toolchain resolution debug flag to see why the non_prebuilt toolchain is not used

Le 3 janvier 2024 03:54:07 GMT+01:00, timothy ***@***.***> a écrit :
>Is there any reason why remote_java_tools_linux not patcheelf'ed?
>```
>Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
>src/main/tools/linux-sandbox-pid1.cc:530: "execvp(external/remote_java_tools_linux/java_tools/ijar/ijar, 0x1a6db30)": No such file or directory
>```
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1874790433
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
