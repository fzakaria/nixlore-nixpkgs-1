From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 20:10:54 +0000
Message-ID: <325926.c2221347211@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2221347211
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One mess that remains is `krb5-config`. It seems applications using `krb5-config` must largely assume that binaries, shared objects, and headers are all present in `krb5-config --prefix`. If they use `krb5-config --libs`, they will link against the right paths. But if they try to use `$(krb5-config --prefix)/lib`, they won't. Previously, this worked because `libkrb5`'s prefix *only* had libraries. It was still wrong for `include`, etc.

This change makes `krb5-config`'s assumption even more onerous. I fixed one package where this cropped up but haven't found any more. Packages without any tests might end up failing at runtime if they make this assumption.

In other words, it's impossible for `krb5-config --prefix` to be correct for a multi-output derivation. We had two outputs, so it was wrong before. Now we have 3 and it's still wrong but in a slightly different way.
