From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains-jdk: 17.0.11 -> 21.0.3
Date: Sun, 16 Jun 2024 19:27:38 +0000
Message-ID: <318036.c2171823952@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036#issuecomment-2171823952
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShadowRZ If I understand correctly, JBR 17 without JCEF is only required to build from source code, but the built executables can work with JBR 21, right?

I understand this is because JDK 17 is [a LTS version](https://en.wikipedia.org/wiki/Java_version_history). I checked [the last time when the JDK required for building was bumped (to 17)](https://github.com/JetBrains/intellij-community/commit/a1c88260765a4e72e5ebf4ce6de3ef9de921e27e), which was in August 2022. It was about a year after JDK 17 had been released in September 2021. JDK 21 was released in September 2023. This provides an estimation of when the next bump could happen.

> introduce a new derivation jetbrains.jdk_17 and pin the source-built IntelliJ on it.

Another way is to provide `jdk_21` as an option and use `jdk_17` as the default. Whichever we decide, I can work on a PR of it.
