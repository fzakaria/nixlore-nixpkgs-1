From: "markshust" <markshust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EOL package removal for nodejs-16_x causes hard failures without deprecation path
Date: Thu, 21 Nov 2024 19:36:56 +0000
Message-ID: <357971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357971
X-GitHub-Login: markshust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The removal of `nodejs-16_x` with a direct `throw` statement causes existing configurations to fail abruptly without providing a deprecation warning or migration path. This breaks the principle of graceful degradation and makes upgrades more difficult than necessary.

## Steps To Reproduce

1. Have a configuration that uses `pkgs.nodejs-16_x` (common in templates like Symfony Flex's devenv)
```nix
languages.javascript = {
  enable = lib.mkDefault true;
  package = lib.mkDefault pkgs.nodejs-16_x;
};
```

2. Run any nix command that evaluates this configuration
```bash
devenv up
```

3. Encounter hard failure:
```
error: nodejs_16 has been removed as it is EOL.
```

## Expected behavior

When encountering an EOL package:
1. Show deprecation warnings before removal
2. Provide clear upgrade paths in messages (e.g., "Please upgrade to nodejs_18 or nodejs_20")
3. Consider graceful fallback to latest LTS version (Node.js 20)
4. Only throw hard errors after sufficient deprecation period

## Screenshots

N/A

## Additional context

This affects many existing templates and configurations in the ecosystem:
- Symfony Flex's current devenv template
- Potentially other project templates using Node.js 16
- Custom user configurations

The current approach of immediate `throw` creates unnecessary friction during upgrades and goes against standard package management practices of graceful deprecation.

Current implementation in nixpkgs:
```nix
nodejs_16 = throw "nodejs_16 has been removed as it is EOL.";
```

## Metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

## Notify maintainers

@edolstra @NixOS/nodejs-maintainers

---

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357971
