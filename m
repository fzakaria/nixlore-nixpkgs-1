From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opencv
Date: Mon, 19 Aug 2024 18:29:45 +0000
Message-ID: <335878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335878
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs @ 50a867f7df806ad7910dcae1285f483279b18c10

```
error:
       … while calling the 'head' builtin

         at /nix/store/bc17y1zgfnw6n16a0w4v6md839j1iwsx-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/bc17y1zgfnw6n16a0w4v6md839j1iwsx-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'nvidia-optical-flow-sdk' missing

       at /nix/store/bc17y1zgfnw6n16a0w4v6md839j1iwsx-source/pkgs/development/libraries/opencv/4.x.nix:378:5:

          377|     cudaPackages.libnpp # npp.h
          378|     cudaPackages.nvidia-optical-flow-sdk
             |     ^
          379|   ] ++ lib.optionals enableCublas [
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335878
