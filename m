From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] gemini-cli: init at 0.1.1
Date: Wed, 25 Jun 2025 16:04:28 +0000
Message-ID: <419947.c3005330742@nixpkgs.nixlore.dev>
In-Reply-To: <419947@nixpkgs.nixlore.dev>
References: <419947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419947#issuecomment-3005330742
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently fails with:

```
error: Cannot build '/nix/store/6vdpwfbv6pq5pn88jlxnxz0yaig4iiqn-gemini-cli-0.1.1-npm-deps.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mi0y5172awbh6gjb8a6b1aldnxcabss1-gemini-cli-0.1.1-npm-deps
       Last 16 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zs3mrr9jk1sinzkzmwn17paryngqsbxc-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       >
       > ERROR: The package-lock.json file does not exist!
       >
       > package-lock.json is required to make sure that npmDepsHash doesn't change
       > when packages are updated on npm.
       >
       > Hint: You can copy a vendored package-lock.json file via postPatch.
       >
       For full logs, run:
         nix log /nix/store/6vdpwfbv6pq5pn88jlxnxz0yaig4iiqn-gemini-cli-0.1.1-npm-deps.drv
```

I think the issue is the `package-lock.json` is incomplete on the npm registry (and does not match what's in the repo  https://github.com/google-gemini/gemini-cli/blob/main/package-lock.json).
