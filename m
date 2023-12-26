From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Tue, 26 Dec 2023 11:38:42 +0000
Message-ID: <276299.c1869479610@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1869479610
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get graalvm working, though in a bit of a roundabout way. I first compile to a .jar file, then run the `buildGraalvmNativeImage` builder provided by Nixpkgs.

There are not many packages on Nixpkgs that use `graalvm` and those that do actually use prebuilt `.jar` files for the job. This is probably why the builder only works with jar files.
I could actually use the maven plugin, but `buildGraalvmNativeImage` has a lot of workarounds ([source](https://github.com/NixOS/nixpkgs/blob/62dbffc2d7afc8f92bdbd861ddeb39e19fe39b2f/pkgs/build-support/build-graalvm-native-image/default.nix)) which I didn't want to worry about.

(Also, I didn't need `zlib`, that was probably a dependency of `graalvm`)
