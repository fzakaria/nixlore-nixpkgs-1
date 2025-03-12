From: "magicus" <magicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: jdk for darwin/aarch64
Date: Wed, 12 Mar 2025 16:51:48 +0000
Message-ID: <387516.c2718517928@nixpkgs.nixlore.dev>
In-Reply-To: <387516@nixpkgs.nixlore.dev>
References: <387516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387516#issuecomment-2718517928
X-GitHub-Login: magicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Disclaimer: I'm a member of the the Build Group in OpenJDK)

It might be possible to compile OpenJDK with a non-Xcode clang, but it will not be possible to compile some of Apple's Frameworks. If bundling those is a problem, then it is a hopeless task. Otherwise, it might just be tricky, since the build assumes you will want to use the clang from Xcode.

Oh, and also, the AWT package depends on the Metal tools, which are only available as part of Xcode, so you will not be able to build java.desktop without it. (That might not be a blocker, though, depending on your use case.)
