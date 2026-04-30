From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 30 Apr 2026 03:26:55 +0000
Message-ID: <424464.rc3165452291@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3165452291
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -51,6 +87,21 @@ in
> [...]
> +                description = "Enable plugins in navidrome (auto-enable if plugins array has plugins)";
> +              };
> +              Folder = mkOption {
> +                default = "${cfg.finalPackage}/share/plugins";
> +                description = "The folder containing navidrome plugins.";
> +                readOnly = true;
> +                type = str;
> +                defaultText = literalExpression ''$${config.services.navidrome.finalPackage}/share/plugins"'';

Looks like https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3089016285 had a typo?


```suggestion
                defaultText = literalExpression ''"''${config.services.navidrome.finalPackage}/share/plugins"'';
```

or, arguably simpler:


```suggestion
                defaultText = literalExpression "\"\${config.services.navidrome.finalPackage}/share/plugins\"";
```

---

```nix
$ nix repl

nix-repl> :p ''$${foo}bar''
$${foo}bar

nix-repl> :p ''"''${foo}bar"''
"${foo}bar"

nix-repl> :p "\"\${foo}bar\""
"${foo}bar"
```

---

FYI if you define `opts = options.services.navidrome` alongside `cfg`, you can also interpolate option paths:
```nix
defaultText = literalExpression "\"\${config.${opts.finalPackage}}/share/plugins\"";
```

In this case that's kinda messy, but it's a nice trick to know.
