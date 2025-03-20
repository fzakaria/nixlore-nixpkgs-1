From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Thu, 20 Mar 2025 21:05:51 +0000
Message-ID: <387173.c2741659736@nixpkgs.nixlore.dev>
In-Reply-To: <387173@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#issuecomment-2741659736
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an unfortunate limitation of how the OCI image spec building works. `streamNixShellImage` builds an attribute set internally and serializes it into the right key-value string list.

https://github.com/moby/docker-image-spec/blob/v1.3.1/spec.md#image-json-field-descriptions

`streamLayeredImage` takes a `config` map which it turns into the OCI image config directly. It doesn't do special handling with `config.Env` to handle attribute sets instead of string lists before transforming `config` to JSON.

https://github.com/NixOS/nixpkgs/blob/0d92fd6af922889834f0f5ef85bfe2bc28149d91/pkgs/build-support/docker/default.nix#L949-L952

If we do want to handle that, it should probably be a separate PR (something like `if builtins.isAttrs then ... else if builtins.isList then ... else ...`).

It's a bit tricky since an override needs to figure out if the `streamLayeredImage` args it's overriding uses a list or attribute set for `config.Env`. We can't drop list support and always assume attribute sets since it breaks backwards compatibility.

We could add conversion helpers which transform between string lists and attribute sets.
