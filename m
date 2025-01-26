From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sun, 26 Jan 2025 19:01:30 +0000
Message-ID: <376800.c2614549730@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2614549730
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the pattern `pkgs.substituteAll` is not detected properly, yet. There are a few matches in `nixos/...`, but they have not been replaced here.

I had considered to check for this pattern for `pkgs.replaceVars` in:

https://github.com/technowledgy/refactor-tractor/blob/050fe10a548fdd5633cd602a49c442bee96becf8/rules/nullify-replace-vars.yml#L6-L7

But I didn't consider it here:

https://github.com/technowledgy/refactor-tractor/blob/050fe10a548fdd5633cd602a49c442bee96becf8/rules/no-substitute-all-nix.yml#L21-L25

One case is especially tricky:

```
nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix:  systemdBootBuilder = pkgs.substituteAll rec {
```

The `rec` would probably be lost when auto-replacing this. Will do that manually.
