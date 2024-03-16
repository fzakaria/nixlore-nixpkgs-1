From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 16 Mar 2024 18:30:47 +0000
Message-ID: <294504.c2002080447@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2002080447
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point it might be easier to just:

```nix
libpq = runCommand ... ''
  ln -s ${postgresql_latest.lib} $out
  ln -s ${postgresql_latest.dev} $dev
''
```

It might need some more work than that, but you get the gist.
