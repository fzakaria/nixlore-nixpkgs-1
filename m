From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.certomancer 0.11.0 -> 0.12.0
Date: Mon, 27 May 2024 19:46:47 +0000
Message-ID: <304985.c2133983382@nixpkgs.nixlore.dev>
In-Reply-To: <304985@nixpkgs.nixlore.dev>
References: <304985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304985#issuecomment-2133983382
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reviewing the changes upstream and related resources, I think we cannot take this issue lightly.
 - https://github.com/MatthiasValvekens/certomancer/issues/12
 - https://github.com/wbond/asn1crypto/pull/230
 - https://github.com/wbond/asn1crypto/pull/265
 - https://github.com/NixOS/nixpkgs/commit/418b5d9e5c316c15f7390cdbacaddd6df4e12c81

`asn1crypto` removed `.hash_algo` for safety reasons, but there hasn’t been a release since that change. Consequently, the package in Nixpkgs has two versions of it. When we use Python 3.12, it includes an unstable version with the patch.

I believe a better approach is to disable the `certomancer` build on Python 3.12 until `asn1crypto` releases a new version and certomancer catches up.

Sorry for linking it to ZHF without sufficient consideration.
