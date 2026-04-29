From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add doc & test for listen to all interfaces
Date: Wed, 29 Apr 2026 10:42:51 +0000
Message-ID: <347823.rc3160329645@nixpkgs.nixlore.dev>
In-Reply-To: <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
References: <347823@nixpkgs.nixlore.dev> <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347823#discussion_r3160329645
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
> @@ -46,6 +47,9 @@
>      machine.wait_for_open_port(3003) # Machine learning
>      machine.succeed("curl --fail http://localhost:2283/")
>  
> +    with subtest("verify listing to any IP (i.e. v4 & v6)"):

Typo in the subtest name: it says "listing" but should be "listening" (this message will show up in test output on failure).
```suggestion
    with subtest("verify listening to any IP (i.e. v4 & v6)"):
```
