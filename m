From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Thu, 06 Feb 2025 07:33:00 +0000
Message-ID: <376800.c2639041560@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2639041560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I got the following error for `udisks`:

```
       > substituteStream() in derivation fix-paths.patch: ERROR: pattern @bash@ doesn't match anything in file '/nix/store/q8y4g5cbkjp5q0x4gwqp28hl089mf8r7-fix-paths.patch'
       For full logs, run 'nix log /nix/store/ccwd8n2rzm36a4riyxh92ahf091s4a0g-fix-paths.patch.drv'.
error: 1 dependencies of derivation '/nix/store/i5ilppms82fby70r18lk7q6bd6yyqdv7-udisks-2.10.1.drv' failed to build
```

The error is correct, the fix-paths.patch file doesn't have `@bash@`. But the `build-replace-vars` script succeeds for this. The derivation the script is building is this:

```
2025-02-06T08:30:15,735|DBG|building for 'pkgs/os-specific/linux/udisks/2-default.nix' with:
        with import ./default.nix {};
        replaceVars ./fix-paths.patch {
      bash = null;
      false = null;
      mdadm = null;
      mkswap = null;
      sed = null;
      sh = null;
      sleep = null;
      swapon = null;
      true = null;
    }
```

I think what's happening here is... we only test half of the replacements this way. What I actually need to do in `build-replace-vars`, is to build **two** derivations, one replacing everything with null, one replacing everything with a fixed string. Otherwise, I am not exercising both error paths of `replaceVars`.
