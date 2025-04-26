From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 26 Apr 2025 12:18:14 +0000
Message-ID: <397316.rc2061275299@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061275299
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -44,36 +65,6 @@ in
> [...]
> -        description = "Timeout for idle client connections in seconds";
> -      };
> -
> -      excludeDomains = lib.mkOption {
> -        type = lib.types.listOf lib.types.str;
> -        default = [ ];
> -        description = "Origin domains to exclude from rewriting in addition to primary domain";
> -      };

Should these have removal assertion modules?

```nix
imports =
  map (
    name:
    lib.mkRemovedOptionModule [ "services" "postsrsd" name ] ''
      `postsrsd` was upgraded to `>= 2.0.0`, with some different behaviors and configuration settings:
        - NixOS Release Notes: https://nixos.org/manual/nixos/unstable/release-notes#sec-nixpkgs-release-25.05-incompatibilities
        - NixOS Options Reference: https://nixos.org/manual/nixos/unstable/options#opt-services.postsrsd.enable
        - Migration instructions: https://github.com/roehling/postsrsd/blob/2.0.10/README.rst#migrating-from-version-1x
        - Postfix Setup: https://github.com/roehling/postsrsd/blob/2.0.10/README.rst#postfix-setup
    ''
  ) [
    "domain"
    "forwardPort"
    "reversePort"
    "timeout"
    "excludeDomains"
  ]
```
