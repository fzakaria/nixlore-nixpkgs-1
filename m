From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Sat, 20 Sep 2025 01:29:28 +0000
Message-ID: <404946.c3314367064@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3314367064
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Preferably however `callPackage` would also expose the raw underlying package blueprint/lambda, which I know others have expressed interest in.

This is a very good point, and the more convincing that it was at least brought up in Tom's linked talk (get a feeling maybe on Matrix too, but can't find). Preferably, we'd split package-discovery and package-calling into two separate phases: instead of a primitive like `packagesFromDirectoryRecursive`, producing `T = attrsOf (Derivation | T)`, we'd have a primitive `scan` producing `A = attrsOf (Constructor | A)`, and a primitive `call : A -> T`, both reusable out-of-tree


> The problem stems from the fact that if an attribute exist in the scope, then callPackage will provide it as an input arguments even if that argument has a default value.
> This also leaves us with this footgun:

Side note: this is why we have things like `{ tritonEffective ? tritonFoo, effectiveStdenv ? stdenvBar, effectiveMagma ? magma-cuda, ... }: ...`
