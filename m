From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fixup tests/common/resolver to work with a local resolver
Date: Sun, 06 Oct 2024 20:08:19 +0000
Message-ID: <346793.c2395568712@nixpkgs.nixlore.dev>
In-Reply-To: <346793@nixpkgs.nixlore.dev>
References: <346793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346793#issuecomment-2395568712
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without the change on master we get this:
```
error:
       … while evaluating the attribute 'drvPath'
         at nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `nodes.acme.services.bind.zones.".".master' was accessed but has no value defined. Try setting the option.
```

I will agree this is another commit that introduced the regression (likely 2800882b4ba4f5f686ff99f7d76171c766aeaf8e but I'm not 100% sure)
