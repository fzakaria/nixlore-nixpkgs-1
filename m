From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add s3Bucket option
Date: Thu, 26 Oct 2023 09:01:49 +0000
Message-ID: <262806.c1780703724@nixpkgs.nixlore.dev>
In-Reply-To: <262806@nixpkgs.nixlore.dev>
References: <262806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262806#issuecomment-1780703724
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference also on PR, this blocks evaluation and thus channels (for `unstable-small` already).
```
nixos.tests.acme.aarch64-linux: error:
       … while calling the 'head' builtin

         at /nix/store/8vm2qc8gqki6i8avyrwy3sjhvc100nib-source/lib/attrsets.nix:850:11:

          849|         || pred here (elemAt values 1) (head values) then
          850|           head values
             |           ^
          851|         else

       … while calling the 'deepSeq' builtin

         at /nix/store/8vm2qc8gqki6i8avyrwy3sjhvc100nib-source/lib/customisation.nix:286:7:

          285|     in if drv == null then null else
          286|       lib.deepSeq drv' drv';
             |       ^
          287|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - Exactly one of the options
       `security.acme.certs.http.example.test.dnsProvider`,
       `security.acme.certs.http.example.test.webroot`,
       `security.acme.certs.http.example.test.listenHTTP` and
       `security.acme.certs.http.example.test.s3Bucket`
       is required.
```

EDIT: locally you can check this e.g. by `nix eval -f. nixosTests.acme.outPath`
