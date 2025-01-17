From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stalwart-cli
Date: Fri, 17 Jan 2025 14:34:00 +0000
Message-ID: <373687.c2598501436@nixpkgs.nixlore.dev>
In-Reply-To: <373687@nixpkgs.nixlore.dev>
References: <373687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373687#issuecomment-2598501436
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many ways to do it and I am not entirely sure what would be the nicest, but what I would do is add a new boolean attribute parameter to the function at the top which defaults to `false`, plus a reference to our own package like:

```
{
  lib,
  rustPlatform,
  # ...
  onlyBuildCli ? falsebuildCliOnly # b,
  stalwart-mail,
  # ...
}:
# ...
```

Then use this variable to modify the build as needed. You can then also set `passthru.cli = stalwart-mail.override { onlyBuildCli = true; };`. You can then access the cli using `stalwart-mail.cli`. If the build should be cached by hydra you'd need to add `stalwart-cli` to the top-level packages.
