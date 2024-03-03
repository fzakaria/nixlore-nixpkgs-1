From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sun, 03 Mar 2024 13:35:11 +0000
Message-ID: <291353.c1975166936@nixpkgs.nixlore.dev>
In-Reply-To: <291353@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#issuecomment-1975166936
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you don't like from the [ "" approach is that it's a little obscure what is happening ?

I do not like that users need to understand

1. what the issue with the provided units is
2. then have to understand how systemd works and allows to override the `ExecStart` that way

I really like if a drvs output is compatible to `systemd.packages` though then it really needs to work out of the box, and should not just error.

The `substituteInPlace` could look like this (not remembering exact calling convention and writing this from memory on mobile, therefore paths will be shortened).

```sh
substitituteInPlace rustic.service --replace ExecStart=/usr/bin/rustic ExecStart=$out/bin/rustic
```

I will also start the review in a minute.
