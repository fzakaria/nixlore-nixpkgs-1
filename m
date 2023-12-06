From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 06 Dec 2023 18:20:53 +0000
Message-ID: <272380.c1843436787@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1843436787
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there some improvements that could be suggested to the upstream, or is the format hopelessly bad?

Here's my list of issues:

1. it generates a lockfile tree, not a single lockfile. Each build.gradle produces 2 lockfiles (for the build script and for the project itself) and 2 "dependency verification" hash lists, and there may be multiple build.gradle files in a project. This means there can be lots of duplication
2. it doesn't store which repo dependencies come from, which actually makes it useless, not only for us to fetch deps from, but for Gradle itself, because different parts of a project may use the same dependency version from different repos, and it may have a different hash (that's not theoretical, it happens in practice, and Gradle docs suggest manual workarounds involving editing the "dependency verification" lockfiles)
3. It doesn't pin SNAPSHOT deps *on purpose*, pretty horrible huh?
4. There's no native way to bundle a project's dependencies. What we're doing right now is a *massive* hack - and it shows, because many manual workarounds are needed, like okio->okio-jvm or kotlin-stdlib-common->kotlin-stdlib redirections. "The Gradle Way" is copying the entire GRADLE\_USER\_HOME... which isn't reproducible *at all*
5. Since Gradle is Turing-complete, so are the dependency lists - and *each separate configuration produces a different set of lockfiles*. What constitutes as "separate" depends on the project, but it's common to have dependencies depend on the target platform if they contain native libs - well, that's on Java devs for relying on jars instead of building stuff from source.
6. Maybe for the aforementioned reasons, maybe because it adds seemingly useless overhead, nobody actually uses lockfiles outside of locked down enterprise contexts
7. Many projects (like Ghidra or some Signal-related project I don't remember the name of) have additional parts of the build script fetch stuff from the internet.

At this point, isn't it normal to give up on Gradle lockfiles? It seems like the entire ecosystem is built in a way as to be as non-reproducible as possible. From what little interaction I had with upstream, it doesn't seem like they'd be very willing to improve it either, but you're welcome to try; I'm not a Java dev, I'm just a nixpkgs contributor, I don't want to waste my effort on proposing changes to people who probably don't have the time to look into why they're necessary.

Good thing is the MITM cache, with some modifications (to add more configuration), can actually be used for other build systems that currently use FODs, so I think this way of doing it is both pragmatic and useful in the long run. Even if there isn't an http(s) proxy setting, we can hijack /etc/ssl (or whatever other paths) and use a proxifier, which should defeat even the most uncooperating build systems. As I already mentioned, this is far from ideal, but it's pragmatic.
