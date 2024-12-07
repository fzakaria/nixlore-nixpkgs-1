From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Sat, 07 Dec 2024 14:06:37 +0000
Message-ID: <347776.c2525177530@nixpkgs.nixlore.dev>
In-Reply-To: <347776@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#issuecomment-2525177530
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's neat! I didn't know `makeWrapper` supported a `--run` argument like that. My current solution is actually to just use Home Manager to write some symlinks into `.local/share/FreeCAD/Macro`. But tweaking the wrapper to create them for you isn't a bad idea.

Another workaround could be to use your `userCfg` parameter, but instead of pointing to a raw XML source file, use  the `substitute` build helper to inject the path of a Nix store path as the value for `ModulePath`:

user.cfg:
```xml
...
        <FCParamGroup Name="Macro">
          <FCText Name="MacroPath">@macroPath@</FCText>
          <FCBool Name="LocalEnvironment" Value="1"/>
          <FCBool Name="RecordGui" Value="1"/>
          <FCBool Name="GuiAsComment" Value="1"/>
          <FCBool Name="ScriptToPyConsole" Value="1"/>
          <FCBool Name="ScriptToFile" Value="0"/>
        </FCParamGroup>
...
```
and then
```nix
freecad.customize { 
  userCfg = pkgs.substitute { 
    src = ./user.cfg;
    # Assuming this is a derivation built with e.g. buildEnv to combine
    # all the .FCMacros into one directory
    macroPath = myMacroDerivation;
    substitutions = [ 
      "--subst-var"
      "macroPath"
    ];
  };
}
```
What I don't like about User Macros, and the reason I'm hoping to replace them with system-wide ones, is that the config file hardcodes the user's home directory in the `MacroPath`, which has already broken my setup when I migrated between machines. I guess this workaround does solve that issue!
