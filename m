From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_unifi_8.5.6_=E2=86=92_8.6.9?=
Date: Sun, 10 Nov 2024 19:22:54 +0000
Message-ID: <355028.c2466854408@nixpkgs.nixlore.dev>
In-Reply-To: <355028@nixpkgs.nixlore.dev>
References: <355028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355028#issuecomment-2466854408
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra does not build and cache mongodb from source due to its license. There is a binary available from upstream though, you can try this in your config (I haven't tested unifi with it):
> 
> `services.unifi.mongodbPackage = pkgs.mongodb-ce;`

Thank you, mongodb-ce solves the "build" part of the problem. The version seems to be correct (mongodb 7.x in both cases), but Unifi does not work because its mongodb instance didn't start, it just kept coredumping. I've tried both by just stating that Unifi's mongodb package is mongodb-ce (as you said) and enabling the mongodb service with mongodb-ce as package, same result.

In case anybody hits this same problem, it was due to a cpu flag configuration issue (I'm working on a QEMU vm), and I found the solution here: https://stackoverflow.com/questions/75472647/mongodb-service-startup-problem-on-ubuntu-22-04-coredump (setting cpu to "host").

Now it's working, I'll wait for your PR to merge and build to migrate my setup. Thank you!
