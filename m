From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add doc & test for listen to all interfaces
Date: Wed, 29 Apr 2026 10:42:51 +0000
Message-ID: <347823.rc3160329693@nixpkgs.nixlore.dev>
In-Reply-To: <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
References: <347823@nixpkgs.nixlore.dev> <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347823#discussion_r3160329693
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
> +      machine.succeed("ss -tln | grep -F '*:2283'")

The `ss -tln | grep -F '*:2283'` assertion is likely to be brittle: `ss` output may show `0.0.0.0:2283`, `[::]:2283`, or only a `tcp6` listener depending on socket settings, so this grep can fail even when binding is correct. Also, it doesn’t actually verify both IPv4 and IPv6 reachability. Consider asserting connectivity explicitly (e.g., curl to 127.0.0.1 and ::1) and/or matching both possible `ss` address formats in a stable way.
```suggestion
    with subtest("verify listening on any IP (i.e. v4 & v6)"):
      machine.succeed("curl --fail http://127.0.0.1:2283/")
      machine.succeed("curl --fail http://[::1]:2283/")
```
