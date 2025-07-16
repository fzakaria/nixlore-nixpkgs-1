From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zulu24_24.0.0_=E2=86=92_24.0.1?=
Date: Wed, 16 Jul 2025 16:16:29 +0000
Message-ID: <420014.c3079335047@nixpkgs.nixlore.dev>
In-Reply-To: <420014@nixpkgs.nixlore.dev>
References: <420014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420014#issuecomment-3079335047
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might get a dependency cycle I think: your update script -> some JVM = openjdk -> on darwin: zulu, which has an update script. The update script does not necessarily _need_ to be run by its own package, but at least I can imagine that it could entail some hacking to get it all working on darwin.

But the update script is only run manually and its results are checked in to Nixpkgs. So this means we don't have to worry about circular dependencies, right?

>  it's much more convenient to whip it all up into a single concise `.sh` file, something you can't really do often with Java

With modern Java, "instance main methods" and `jbang` (to load Jackson or Gson) it's possible to write fairly concise Java tools in a single file, which is what I am experimenting with.


> I can find [one or two](https://github.com/NixOS/nixpkgs/tree/5c1f8cbc70cd5e6867ef6a2a06d27a40daa07010/nixos/modules/services/amqp/activemq/ActiveMQBroker.java) instances of java files with a functional purpose already in-tree, but it's far from common.

You can count the number of `.java` files in Nixpkgs repo on one hand.
