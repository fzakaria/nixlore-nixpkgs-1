From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Mon, 02 Jun 2025 13:28:14 +0000
Message-ID: <410379.c2930729492@nixpkgs.nixlore.dev>
In-Reply-To: <410379@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#issuecomment-2930729492
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `python313Packages.future` (dependency of `python313Packages.oic`) evaluate now on the `master` branch?

```
nix build --no-link --print-out-paths -L github:NixOS/nixpkgs/refs/pull/410379/head#python313Packages.future
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/nhnip4n18g1h7zji80ff15w69mqdgwwd-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … in the condition of the assert statement
         at /nix/store/nhnip4n18g1h7zji80ff15w69mqdgwwd-source/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: future-1.0.0 not supported for interpreter python3.13
```
