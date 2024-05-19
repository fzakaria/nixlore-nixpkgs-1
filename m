From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 16:10:35 +0000
Message-ID: <312887.rc1606061460@nixpkgs.nixlore.dev>
In-Reply-To: <312887.r2065108232@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev> <312887.r2065108232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#discussion_r1606061460
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/share-jvm/hook.sh b/pkgs/by-name/sh/share-jvm/hook.sh
> @@ -0,0 +1,12 @@
> [...]
> +
> +shareJvm() {
> +    if [ "${dontShareJvm-}" = 1 ]; then return; fi
> +
> +    if [ ! -d "${!outputBin:?}" ]; then return; fi
> +
> +    mkdir -p "${!outputBin:?}/share/jvm"
> +    ln -fs "${!outputBin:?}" "${!outputBin:?}/share/jvm/${name}"

I would rather opt for `lib`, which is usually meant for platform specific things, and is already more of a convention in Gradle:

> [/usr/lib{,64}/jvm, {/opt,/usr/{,local/}}java](https://github.com/gradle/gradle/blob/766a6288794e4f5b78ad44e9ba8b0a2204d3c439/platforms/jvm/jvm-services/src/main/java/org/gradle/jvm/toolchain/internal/LinuxInstallationSupplier.java#L36)

```suggestion
    mkdir -p "${!outputBin:?}/lib/jvm"
    ln -fs "${!outputBin:?}" "${!outputBin:?}/share/lib/${name}"
```


The `share` is described in [Wiki about FHS](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard) as:

```
Architecture-independent (shared) data.
```

And, JVM is architecture dependent.

---

Though, IMO, `lib` isn't totally correct either. As JVM is collection of binaries and libraries. But, it's an already adopted pattern.
