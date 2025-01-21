From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/earlyoom: fix desktop notification and add tests
Date: Tue, 21 Jan 2025 23:20:48 +0000
Message-ID: <375649.rc1924482374@nixpkgs.nixlore.dev>
In-Reply-To: <375649.patch.f1e8fef25404@nixpkgs.nixlore.dev>
References: <375649@nixpkgs.nixlore.dev> <375649.patch.f1e8fef25404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375649#discussion_r1924482374
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/earlyoom-notify.nix b/nixos/tests/earlyoom-notify.nix
> @@ -0,0 +1,86 @@
> [...]
> +          ret = json.loads(machine.succeed("${sudo} makoctl list"))
> +          return any(
> +            "Low memory! Killing process" in n["body"]["data"] \
> +            for ns in ret["data"] \
> +            for n in ns);
> +        retry(hasOOMNotification)
> +
> +      machine.screenshot("got-oom-notification")

> Unresolved: The test produces a screenshot for manual assessment, but it is non-deterministic because the notification includes a PID. Should we keep or remove it?

If I understand correctly, the programmatic test is by string parsing `makoctl list` and `machine.screenshot("got-oom-notification")` is what produces `got-oom-notification.png` when running `nix build .#nixosTests.earlyoom-notify`. If the test works automatically and people can inspect the screenshot manually if they wish, why does it matter that the screenshot is non-deterministic if people are looking at it (and not computers)?

NixOS module tests are so futuristic !! Very cool.
