From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Fri, 20 Jun 2025 18:16:19 +0000
Message-ID: <415265.c2992443865@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2992443865
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the technical part of this PR:

The assumption was correct, and the issue was indeed fixed, however a new error popped up:

```
icann-rdap-cli/tests/integration/test_jig.rs:56:14:
icann-rdap> listening on interface: IO(Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" })
```

The error was thrown when the integration-tests try to open a port: https://github.com/icann/icann-rdap/blob/376f1bcd4ce00d19c44aa318473491b7d78ac395/icann-rdap-cli/tests/integration/test_jig.rs#L54
This could be caused by multiple issues, like a port collision on the build-host, or the library trying to open a port on 0.0.0.0.
There were some changes on the nix darwin configuration in 2024, they were backported and should be in the nix version used by your build server (https://github.com/NixOS/nix/pull/11270).
However, I do not have a machine running darwin to confirm this issue and I would not be surprised with more issues appearing down the line.
It's clear that upstream icann-rdap does not support developer setups on darwin, thus I decided to follow their path and to disable the checkPhase for darwin.
