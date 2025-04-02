From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: remove
Date: Wed, 02 Apr 2025 16:06:52 +0000
Message-ID: <395514.rc2025164940@nixpkgs.nixlore.dev>
In-Reply-To: <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
References: <395514@nixpkgs.nixlore.dev> <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395514#discussion_r2025164940
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -25,6 +25,9 @@
>  
>  - The default PHP version has been updated to 8.4.
>  
> +- Grafana Agent, both the package as well as the NixOS module have been removed, as they're incompatible with the remaining Go compilers available in nixpkgs and will also become EOL during the 25.05 lifecycle.

This is currently in the "Highlights" sections, but should be in the "Backward Incompatibilities" instead.

Also, I came up with the following. The important bit being a pointer to `grafana-alloy` and maybe even a link to their migration docs, so users aren't left in the dust when reading the release notes or one of the eval errors.

Feel free to rewrite and modify this (and the suggestions below) to your liking, as long as you mention `grafana-alloy`.

Hope that makes sense.

```suggestion
- `grafana-agent` and `services.grafana-agent` have been removed in favor of Grafana Alloy (`grafana-alloy` and `services.alloy`, as they depend on an EOL compiler version and will become EOL during the 25.05 lifecycle. Grafana recommends migrating to `grafana-alloy` (`services.alloy`). See https://grafana.com/docs/alloy/latest/set-up/migrate/ for details.
```
