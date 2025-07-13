From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: remove unused staticfiles
Date: Sun, 13 Jul 2025 14:11:17 +0000
Message-ID: <423982.c3067071385@nixpkgs.nixlore.dev>
In-Reply-To: <423982@nixpkgs.nixlore.dev>
References: <423982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423982#issuecomment-3067071385
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423982`
Commit: `82eb03f698402ec02e9feb81449d2cd2b7c4f8c9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- argo-workflows

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- argo-workflows

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- argo-workflows

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- argo-workflows

---

Error logs: `x86_64-darwin`

argo-workflows
<pre>https://temp-cache.nix-community.org/xxp77mbpcy2n3dlvf0i93ic1nlxf86i1.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/i3kmwmgv6zfqaqh9xnlk0nmrz4vs7yd9-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Building subPackage ./cmd/argo
buildPhase completed in 3 minutes 34 seconds
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.41.0/honnef.co/go/netdb/netdb.go:700 +0x70b</pre>

---

Error logs: `aarch64-darwin`

argo-workflows
<pre>@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/i3kmwmgv6zfqaqh9xnlk0nmrz4vs7yd9-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Building subPackage ./cmd/argo
buildPhase completed in 2 minutes 29 seconds
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.41.0/honnef.co/go/netdb/netdb.go:700 +0x648</pre>

---

darwin failures seem sandbox related, not caused here.
