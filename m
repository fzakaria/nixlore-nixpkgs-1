From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mattermost: 9.11.11 -> 10.5.2; use formats.json; squash systemd-tmpfiles warning
Date: Sun, 26 Jan 2025 00:56:24 +0000
Message-ID: <376838.rc1929635522@nixpkgs.nixlore.dev>
In-Reply-To: <376838.patch.1f67f0f1c99f@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev> <376838.patch.1f67f0f1c99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838#discussion_r1929635522
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mattermost/default.nix b/nixos/tests/mattermost/default.nix
> @@ -342,39 +344,54 @@ import ../make-test-python.nix (
> [...]
>                args.append(shlex.quote(str(nixos_version)))
>              node.succeed(' '.join(args))
>  
> -        def run_mattermost_tests(mutableToplevel: str, mutable,
> -                                 mostlyMutableToplevel: str, mostlyMutable,
> +        def switch_to_specialisation(node, toplevel: str, specialisation: str):
> +          print(f"switch_to_specialisation({node.name!r}, {toplevel!r}, {specialisation!r})", file=sys.stderr)
> +          node.succeed(f"{toplevel}/specialisation/{specialisation}/bin/switch-to-configuration switch || true")

For a variety of reasons, the config switch can fail for unrelated reasons to Mattermost if we're on unstable, but Mattermost may still restart. We should just wait for it to come up.
