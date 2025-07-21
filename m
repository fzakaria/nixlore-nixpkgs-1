From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 15.3.1
Date: Mon, 21 Jul 2025 13:18:25 +0000
Message-ID: <424476.r3038072554@nixpkgs.nixlore.dev>
In-Reply-To: <424476@nixpkgs.nixlore.dev>
References: <424476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424476#pullrequestreview-3038072554
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In my opinion this package needs to be rewritten.

It is a javascript application, so should follow the standards in https://nixos.org/manual/nixpkgs/unstable/#language-javascript

Which means using `buildNpmPackage`

Not to mention that the current source does not build:

`error: builder for '/nix/store/s3nv61c7a8jc33xlxdgy2j2v4x198hd2-ccusage-15.3.1.drv' failed with exit code 1;`
```
error: builder for '/nix/store/s3nv61c7a8jc33xlxdgy2j2v4x198hd2-ccusage-15.3.1.drv' failed with exit code 1;
       last 20 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7pwq6vqljillfl20yq5imhhkijs9x829-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > \npm error code EJSONPARSE
       > \npm error path /build/source/package.json
       > \npm error JSON.parse Unexpected token "]" (0x5D), ..."
       > npm error JSON.parse             ".",
       > npm error JSON.parse
       > npm error JSON.parse  ],
       > npm error JSON.parse         "engin"... is not valid JSON while parsing '{
       > npm error JSON.parse      "name": "ccusage",
       > npm error JSON.parse         "type": "module",'
       > \npm error JSON.parse Failed to parse JSON data.
       > npm error JSON.parse Note: package.json must be actual JSON, not just JavaScript.
       > \npm error A complete log of this run can be found in: /build/.npm/_logs/2025-07-21T13_12_37_519Z-debug-0.log
       > \
       For full logs, run:
         nix log /nix/store/s3nv61c7a8jc33xlxdgy2j2v4x198hd2-ccusage-15.3.1.drv
```
