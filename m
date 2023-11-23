From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix build on clang 12+
Date: Thu, 23 Nov 2023 16:29:48 +0000
Message-ID: <269340.c1824696814@nixpkgs.nixlore.dev>
In-Reply-To: <269340@nixpkgs.nixlore.dev>
References: <269340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269340#issuecomment-1824696814
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, okay. That’s unexpected. It’s failing because `stdenv.cc.libcxx` is null, which would only happen if building with clang on Linux. Some PostgreSQL packages use llvmPackage.stdenv, so I guess that’s how it’s happening. I’ll push an updated PR.
