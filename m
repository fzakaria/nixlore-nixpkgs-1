From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome missing 'gnome-backgrounds' attribute, won't rebuild
Date: Sat, 28 Sep 2024 02:12:07 +0000
Message-ID: <344987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344987
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i recently tried switching to gnome, but every time i try rebuilding it gives me this error. i'm using nixos 24.05

```
error:
       … while calling the 'head' builtin
         at /nix/store/65xpqkz92d9j7k5ric4z8lzhiigxsfbg-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'
         at /nix/store/65xpqkz92d9j7k5ric4z8lzhiigxsfbg-source/lib/modules.nix:809:9:
          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'gnome-backgrounds' missing
       at /nix/store/7p57v4aafms3zb90xrsblcaiww307kv2-modules/gnome/nixos.nix:22:43:
           21|     # which will then download the pack regardless of its exclusion below.
           22|     environment.gnome.excludePackages = [ pkgs.gnome-backgrounds ];

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344987
