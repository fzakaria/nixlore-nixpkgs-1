From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: make deriv options overridable attributes
Date: Sat, 08 Jun 2024 15:21:26 +0000
Message-ID: <317746.c2156074543@nixpkgs.nixlore.dev>
In-Reply-To: <317746@nixpkgs.nixlore.dev>
References: <317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317746#issuecomment-2156074543
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah - I see - yes like this the asserts can be overridden out, unlike on top-level - quite nice.

>  I also thought that any value stored as a direct property on the derivation itself (i.e. passed as a env to the builder) would also be available after an import my-derivation.drvPath

Theoretically one could `builtins.readFile x.drvPath` and parse it - I don't know about "pure evaluation mode" though. (One might get dark side points for this).

Hmm a little bit out of scope - but regarding the zstd case - for linux we could allow compression + purge by using a static libzstd.a - I don't know about macos.

> I guess all I have to go off of is a "feeling" that it's nice to have the flags which control the build process live directly on the derivation 

heh, they say one should follow their gut feeling - go for it (-:
