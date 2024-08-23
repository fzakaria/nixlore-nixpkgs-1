From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.7.0-unstable-2024-08-10 -> 0.8.0
Date: Fri, 23 Aug 2024 21:29:34 +0000
Message-ID: <336799.c2307834906@nixpkgs.nixlore.dev>
In-Reply-To: <336799@nixpkgs.nixlore.dev>
References: <336799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336799#issuecomment-2307834906
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR builds for me on `x86_64-linux` as is and I wouldn't have opened this PR if it wouldn't.
Additionally to `x86_64-linux`, ofborg is also able to successfully build this on `aarch64-linux`.

On what architecture are you experiencing the build issues you are describing?
Can you share logs?

Also I don't really understand the issue with the `Cargo.lock` referring to itself, `rustic-rs`, as `0.7.0-dev` while `Cargo.toml` reads `0.8.0`.

For embedding version information, e.g. used by `rustic --version`, the value from `Cargo.toml` is used.

```shell
# result/bin/rustic --version
rustic 0.8.0
```

I might be missing something here as well, so if you find the time, I would highly appreciate it if you can shed some light on what the issue with that is.

And finally, rather than vendoring the whole `Cargo.lock`, I would patch the single line.
But only if this turn out to be an issue.
