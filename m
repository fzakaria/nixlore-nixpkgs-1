From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.mkRenamedOptionModule: does not handle `mkForce` priority
Date: Tue, 03 Jun 2025 12:36:18 +0000
Message-ID: <369491.c2935035078@nixpkgs.nixlore.dev>
In-Reply-To: <369491@nixpkgs.nixlore.dev>
References: <369491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369491#issuecomment-2935035078
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doRename` and `mkRenamedOptionModule` both handle priority, but - and this is going to sound rather silly - in the example, `[ "bar" ]` is not an option, but a tree of options.

The following rename module works, and can be used as a workaround:
```nix
      (mkRenamedOptionModule [ "foo" "enable" ] [ "bar" "enable" ])
```

This can and should be fixed, by making the generated module perform introspection on the `options` module argument. It can do so in the expression it provides for `config`.
