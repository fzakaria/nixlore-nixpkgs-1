From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Wed, 01 May 2024 21:39:24 +0000
Message-ID: <306077.c2089180077@nixpkgs.nixlore.dev>
In-Reply-To: <306077@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#issuecomment-2089180077
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I agree that would be best, though I'm unsure if I can land it in this PR. I played around a bit, and I guess one thing to do would be something like this:

```
  passthru.tests = {
    equal-zig-version = ''
      test "$(${zls.meta.mainProgram} --version)" = "$(${zig.meta.mainProgram} version)"
  };
```

But that is only a test inside of `zls`. If the "global" `zig` is changed, this will still succeed, as the `zig` input to `zls` is pinned in `all-packages`.

I thought about adding a `tests.nix` file that is called with `callPackage`, as that would "inject" the correct version of `zig` AFAIU, but then the zig input would basically not be overridable at all anymore.
