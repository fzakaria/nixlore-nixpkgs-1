From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catboost: 1.2.7 -> 1.2.8
Date: Mon, 12 May 2025 23:50:41 +0000
Message-ID: <399028.c2874591539@nixpkgs.nixlore.dev>
In-Reply-To: <399028@nixpkgs.nixlore.dev>
References: <399028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399028#issuecomment-2874591539
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you just need to update the case in postPatch to match upstream:
```diff
- sed -i "s/OpenSSL::OpenSSL/OpenSSL::SSL/g" $cmakelists
+ sed -i "s/openssl::openssl/OpenSSL::SSL/g" $cmakelists
```
