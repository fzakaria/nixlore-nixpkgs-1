From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.amazonka: fix build
Date: Mon, 27 Jan 2025 15:26:44 +0000
Message-ID: <376564.c2616065732@nixpkgs.nixlore.dev>
In-Reply-To: <376564@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564#issuecomment-2616065732
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann just applied all the changes you suggested, thanks!

Dropping the extra check in `isAmazonkaService` resulted in:

```
error: builder for '/nix/store/mwnnxggp4a9q3qs7yflqmp9kap9w8cnw-amazonka-test-2.0.drv' failed with exit code 1;
       last 7 log lines:
       > Running phase: setupCompilerEnvironmentPhase
       > Build with /nix/store/hr956yv00g1xj720fpycx6splwc2i1h9-ghc-9.8.4.
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/cqlihi82fmppqkx1x9clrbsirgyc519g-source
       > source root is source
       > find: ‘source/lib/services/amazonka-test’: No such file or directory
       > chmod: cannot access 'source/lib/services/amazonka-test': No such file or directory
       For full logs, run 'nix log /nix/store/mwnnxggp4a9q3qs7yflqmp9kap9w8cnw-amazonka-test-2.0.drv'.
error: 1 dependencies of derivation '/nix/store/zypsnywawdk7bwkiam0f6y17d5rk61jp-amazonka-sso-2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r2slygxlldb47q1g25kswbla3bm0da3a-amazonka-2.0.drv' failed to build
```

when building `nix build .#haskellPackages.amazonka`, so I left it in.
