From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add functions setting
Date: Fri, 21 Feb 2025 15:29:46 +0000
Message-ID: <377595.rc1965685207@nixpkgs.nixlore.dev>
In-Reply-To: <377595.patch.7a0016b1035e@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev> <377595.patch.7a0016b1035e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595#discussion_r1965685207
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -239,6 +378,41 @@ in
> [...]
> +                body = if lib.isAttrs def then def.body else def;
> +              in
> +              fishIndent "${name}.fish" ''
> +                function ${name}${modifiers}
> +                  ${lib.strings.removeSuffix "\n" body}
> +                end
> +              '';
> +          };

The extra nesting isn't necessary, one can do
```suggestion
          value.source =
            let
              modifierStr = n: v: lib.optional (v != null) ''--${n}="${toString v}"'';
              modifierStrs = n: v: lib.optional (v != null) "--${n}=${toString v}";
              modifierBool = n: v: lib.optional (v != null && v) "--${n}";

              mods =
                with def;
                modifierStr "description" description
                ++ modifierStr "wraps" wraps
                ++ modifierStr "on-event" onEvent
                ++ modifierStr "on-variable" onVariable
                ++ modifierStr "on-job-exit" onJobExit
                ++ modifierStr "on-process-exit" onProcessExit
                ++ modifierStr "on-signal" onSignal
                ++ modifierBool "no-scope-shadowing" noScopeShadowing
                ++ modifierStr "inherit-variable" inheritVariable
                ++ modifierStrs "argument-names" argumentNames;

              modifiers = if lib.isAttrs def then " ${toString mods}" else "";
              body = if lib.isAttrs def then def.body else def;
            in
            fishIndent "${name}.fish" ''
              function ${name}${modifiers}
                ${lib.strings.removeSuffix "\n" body}
              end
            '';
```
