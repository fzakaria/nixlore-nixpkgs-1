From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTests.installer.simpleUefiSystemdBoot` fails on darwin
Date: Mon, 19 May 2025 07:29:43 +0000
Message-ID: <408618.c2889918019@nixpkgs.nixlore.dev>
In-Reply-To: <408618@nixpkgs.nixlore.dev>
References: <408618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408618#issuecomment-2889918019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a "frankenbuild" - where distinct parts of the graph were built against distinct impurities of two builds of the same dependency. In this case, `closureInfo` might have run against a different run with different impurity outcomes of `linux-pam-1.6.1^man` than the `linux-pam-1.6.1^man` you're pulling into the image.
That would make it tricky to reproduce.
Also I'm just speculating.
