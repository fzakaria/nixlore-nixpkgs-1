From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `mindustry` (and `mindustry-wayland`) on aarch64-linux
Date: Fri, 10 Jan 2025 04:10:13 +0000
Message-ID: <357501.c2581703770@nixpkgs.nixlore.dev>
In-Reply-To: <357501@nixpkgs.nixlore.dev>
References: <357501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357501#issuecomment-2581703770
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely an Arc issue, as the JNI definition for Linux looks like this:

https://github.com/Anuken/Arc/blob/152e49944a1de4653c6aa8c822b03915fcdf25ba/arc-core/build.gradle#L31-L35

which in turn enables the flags via:

https://github.com/libgdx/gdx-jnigen/blob/b53e540b1d7090a9501286251261836879af764e/compiling/gdx-jnigen/src/main/java/com/badlogic/gdx/jnigen/BuildTarget.java#L391-L403

gdx-jnigen has correct configuration flags for Linux AArch64 but seems like it's not applied. due to the Arc's JNI config
