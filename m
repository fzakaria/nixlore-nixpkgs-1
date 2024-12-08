From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add randomHash helper
Date: Sun, 08 Dec 2024 13:11:06 +0000
Message-ID: <362599.c2525843302@nixpkgs.nixlore.dev>
In-Reply-To: <362599@nixpkgs.nixlore.dev>
References: <362599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362599#issuecomment-2525843302
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although, having just written this, how about something like `lib.fakeHash' "<string>"` where the resulting hash depends on the given string. It's not as easy to use, but you can do `lib.fakeHash' "a"`, `lib.fakeHash' "b"`.

This has the added benefit that you can know which failing hash corresponds to which source location. We can even take it a step further and require `<string>` to be hexadecimal, such that you can get
```nix
lib.fakeHash' "123" == "1230000000000000000000000000000000000000000000000000"
```
Therefore making it even easier.
