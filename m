From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neonmodem: init at 1.0.6
Date: Wed, 11 Jun 2025 02:52:14 +0000
Message-ID: <388207.c2961094814@nixpkgs.nixlore.dev>
In-Reply-To: <388207@nixpkgs.nixlore.dev>
References: <388207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388207#issuecomment-2961094814
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since 921e688d5ff0:
- Rebase to pull in 8646ca52f368 (build-support/go: support `finalAttrs` through `lib.extendMkDerivation`, 2025-03-16)
- Use `finalAttrs` pattern now that #390220 has been merged
- Do not reference `src.tag` in `changelog`, as `src` may be overridden.

```diff
1:  921e688d5ff0 ! 1:  c5f9d28a33f3 neonmodem: init at 1.0.6
@@ pkgs/by-name/ne/neonmodem/package.nix (new)
 +  installShellFiles,
 +}:
 +
-+buildGoModule rec {
++buildGoModule (finalAttrs: {
 +  pname = "neonmodem";
 +  version = "1.0.6";
 +
 +  src = fetchFromGitHub {
 +    owner = "mrusme";
 +    repo = "neonmodem";
-+    tag = "v${version}";
++    tag = "v${finalAttrs.version}";
 +    hash = "sha256-VLR6eicffA0IXVwEZMvgpm1kVmrLYVZOtq7MSy+vIw8=";
 +  };
 +
@@ pkgs/by-name/ne/neonmodem/package.nix (new)
 +    description = "BBS-style TUI client for Discourse, Lemmy, Lobsters, and Hacker News";
 +    homepage = "https://neonmodem.com";
 +    downloadPage = "https://github.com/mrusme/neonmodem/releases";
-+    changelog = "https://github.com/mrusme/neonmodem/releases/tag/${src.tag}";
++    changelog = "https://github.com/mrusme/neonmodem/releases/tag/v${finalAttrs.version}";
 +    license = lib.licenses.gpl3Only;
 +    maintainers = with lib.maintainers; [ acuteaangle ];
 +    mainProgram = "neonmodem";
 +  };
-+}
++})
```
