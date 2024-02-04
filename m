From: "erikkrieg" <erikkrieg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pkl
Date: Sun, 04 Feb 2024 06:06:54 +0000
Message-ID: <286104.c1925594075@nixpkgs.nixlore.dev>
In-Reply-To: <286104@nixpkgs.nixlore.dev>
References: <286104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286104#issuecomment-1925594075
X-GitHub-Login: erikkrieg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a maintainer, but took a look at this out of curiosity. This project is written in Java/Kotlin and built with Gradle. I was messing around with a derivation to build it from source but hit a lot of walls with the gradle build. Made progress on several issues. Reached a point where it _seems_ like Gradle expects JDK version 11 for some tasks, but then claims to need v17.0 for others? GraalVm is installed as one of the tasks and is configured to use v17.0, but since I set `JAVA_HOME` v17 might not be used by the correct task?

Honestly, since this is the first time I've looked at building Java software I don't know what I'm doing and have gone well past the amount of time I intended to look at this :P

Curious to see someone with actual Java build experience take a crack at it.
