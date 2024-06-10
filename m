From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable tests on darwin
Date: Mon, 10 Jun 2024 05:30:36 +0000
Message-ID: <318383.c2157300976@nixpkgs.nixlore.dev>
In-Reply-To: <318383@nixpkgs.nixlore.dev>
References: <318383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318383#issuecomment-2157300976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this a few days ago, and one big problem is System Integrity Protection. Having this enabled will reset `DYDL_LIBRARY_PATH`, which is required while running the tests. Also see the [upstream discussion](https://www.postgresql.org/message-id/flat/CA%2BTgmoYGi5oR8Rvb2-SY1_WEjd76H5gCqSukxFQ66qR7MewWAQ%40mail.gmail.com).

One thing to work around that would be to move the tests to the install check phase, i.e.

```nix
doCheck = false;
doInstallCheck = true;
installCheckTarget = "check";
```

I have not succeeded with that though. So before tests can be enabled for darwin, this needs to be sorted out, too.
