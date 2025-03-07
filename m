From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Fri, 07 Mar 2025 14:46:38 +0000
Message-ID: <387031.c2706631888@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2706631888
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now supports multiple versions and includes both 4.3/4.4.

I'm not a big fan of how big this is getting:

```
  godotPackages = callPackage ../development/tools/godot { };

  inherit (godotPackages)
    godot3
    godot3-export-templates
    godot3-headless
    godot3-debug-server
    godot3-server
    godot3-mono
    godot3-mono-export-templates
    godot3-mono-headless
    godot3-mono-debug-server
    godot3-mono-server
    ;

  godot_4_3 = godotPackages.godot_4_3.godot;
  godot_4_3-mono = godotPackages.godot_4_3.godot-mono;
  godot_4_3-export-templates = godotPackages.godot_4_3.godot.export-templates;
  godot_4_4 = godotPackages.godot_4_4.godot;
  godot_4_4-mono = godotPackages.godot_4_4.godot-mono;
  godot_4_4-export-templates = godotPackages.godot_4_4.godot.export-templates;
  godot_4 = godotPackages.godot_4.godot;
  godot_4-mono = godotPackages.godot_4.godot-mono;
  godot_4-export-templates = godotPackages.godot_4.godot.export-templates;
  godot = godotPackages.godot.godot;
  godot-mono = godotPackages.godot.godot-mono;
  godot-export-templates = godotPackages.godot.godot.export-templates;
```

or the fact that we have confusing attrpaths like `godotPackages.godot.godot`.

The idea is that we've centralised everything in `godotPackages`, and we have an attrset for each version.  Some are aliased, like `godot -> godot_4 -> godot_4_4`.  Each version has `godot` and `godot-mono`.  The export templates are currently in `passthru.export-templates` for each godot package.

Maybe we don't need top level attributes for all of these?

I always struggle with how to structure things like this, so feedback is welcome.  There are so many different examples of things with multiple versions structured in different ways:

- `flutterPackages.v3_27`
- `llvmPackages_17.clang`
- `javaPackages.compiler.openjdk11`
- etc
