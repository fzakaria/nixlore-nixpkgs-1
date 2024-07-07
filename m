From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.plugins: add protocol-buffers plugin
Date: Sun, 07 Jul 2024 09:56:14 +0000
Message-ID: <325221.c2212392245@nixpkgs.nixlore.dev>
In-Reply-To: <325221@nixpkgs.nixlore.dev>
References: <325221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325221#issuecomment-2212392245
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the plugin in my config, I get:

```
error:
       … while calling the 'head' builtin

         at /nix/store/gwdrgcmnnxji8laxiv7zyhi8s1iijcgw-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/gwdrgcmnnxji8laxiv7zyhi8s1iijcgw-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute '"https://plugins.jetbrains.com/files/14004/523287/protoeditor-241.15989.49.zip"' missing

       at /nix/store/d5bkvkprzd8f9zw8fjkgnzmw3g9h8flk-source/pkgs/applications/editors/jetbrains/plugins/default.nix:27:10:

           26|     if !specialPluginsInfo ? "${id}"
           27|     then files."${file}"
             |          ^
           28|     else
```

Not sure what's going on there. @liff do you maybe have an idea? You worked in this area recently.
