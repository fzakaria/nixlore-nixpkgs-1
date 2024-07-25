From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Thu, 25 Jul 2024 21:18:26 +0000
Message-ID: <325926.c2251413359@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2251413359
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resolved the merge conflicts.

Regarding the `libkrb5` -> `krb5` rename: Packages semantically opting into libraries only via `libkrb5` is handy. One way we could preserve that would be to have `libkrb5` be a "dev"-only package that only contains modified `.pc` files which only remember paths to `lib` and `dev`. This would have the downside that expressions like `${libkrb5}/lib` wouldn't work.

It's almost like we want a way to propagate `disallowedReferences` to help temper the magic of automatic run-time dependency discovery. We could also do something like that in the form of a setup hook.
