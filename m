From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: documentation/lib: `lib.attrsets.unionOfDisjoint` is documented confusingly
Date: Wed, 02 Jul 2025 18:06:45 +0000
Message-ID: <412490.c3028846977@nixpkgs.nixlore.dev>
In-Reply-To: <412490@nixpkgs.nixlore.dev>
References: <412490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412490#issuecomment-3028846977
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this would be less confusing in my opinion:

`unionOfDisjoint x y` is equivalent to `x // y`, but accessing an attribute which was present in both `x` and `y` will `assert` with an error message. This operator is commutative, unlike `//`.
