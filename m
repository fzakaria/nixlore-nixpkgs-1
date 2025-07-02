From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Wed, 02 Jul 2025 08:23:29 +0000
Message-ID: <421579.c3026928388@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-3026928388
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way we can mitigate an expensive equality check would be to optimistically try the simple check first. I.e. internally use `==` to check referential equality before falling back to the current logic.

---

Another thing we can do, to avoid filtering the attrs every time, would be to restructure what `lib.systems.elaborate` returns. We could split up a set of "inputs", "outputs", and "lib" (for functions), then `lib.systems.equals` could compare "outputs" and ignore the rest.

The existing API could be retained by merging these attrs together:

```nix
platform =
  platform.inputs
  // platform.outputs
  // platform.lib
  // {
    inputs = {};
    outputs = {};
    lib = {};
  };
```

This would be semantically the same as filtering out functions, but without ever needing to actually do any work.

`lib.systems.equals` would just become `x.outputs == y.outputs`, internally.

This also feels like a step in the right direction for separating platform inputs and outputs, as @emilazy previously advocated for and may help @wolfgangwalther with the concept of "overridable" platforms.
