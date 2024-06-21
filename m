From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 4.3.0 -> 4.4.0
Date: Fri, 21 Jun 2024 22:05:25 +0000
Message-ID: <320061.c2183523873@nixpkgs.nixlore.dev>
In-Reply-To: <320061@nixpkgs.nixlore.dev>
References: <320061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320061#issuecomment-2183523873
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build fails with
```
Running phase: installPhase
install: cannot stat '../lib_lightgbm.so': No such file or directory
```
You could use `stdenv.hostPlatform.extensions.sharedLibrary` there, or mark the package broken on darwin based on this comment `  # Skip APPLE in favor of linux build for .so files`
