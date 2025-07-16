From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zulu24_24.0.0_=E2=86=92_24.0.1?=
Date: Wed, 16 Jul 2025 11:41:46 +0000
Message-ID: <420014.c3078203557@nixpkgs.nixlore.dev>
In-Reply-To: <420014@nixpkgs.nixlore.dev>
References: <420014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420014#issuecomment-3078203557
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Java (with `jbang` to download Jackson or another JSON library) can do the job and might be nice if Nix JVM maintainers are mostly Java devs and/or comfortable coding in Java

I agree. I just usually prefer shell scripts over another high-level lanuage for an update script, especially in this case since zulu is used as a bootstrap JVM on darwin. You might get a dependency cycle I think: your update script -> some JVM = openjdk -> on darwin: zulu, which has an update script. The update script does not necessarily _need_ to be run by its own package, but at least I can imagine that it could entail some hacking to get it all working on darwin.

You don't really get that with bash or nushell, since they are relatively low in the dependency graph. Also to me it's much more convenient to whip it all up into a single concise `.sh` file, something you can't really do often with Java, but that's just personal preference. I can find [one or two](https://github.com/NixOS/nixpkgs/tree/5c1f8cbc70cd5e6867ef6a2a06d27a40daa07010/nixos/modules/services/amqp/activemq/ActiveMQBroker.java) instances of java files with a functional purpose already in-tree, but it's far from common.
