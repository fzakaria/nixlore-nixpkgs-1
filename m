From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Sat, 13 Apr 2024 13:00:45 +0000
Message-ID: <303225.rc1564011127@nixpkgs.nixlore.dev>
In-Reply-To: <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev> <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#discussion_r1564011127
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/terminal-exec.nix b/nixos/modules/config/xdg/terminal-exec.nix
> @@ -0,0 +1,58 @@
> [...]
> +        description = ''
> +          Configuration options for XDG terminal execution utility.
> +
> +          The keys are the desktop environments, and the values are a list of terminals' [desktop file IDs](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s02.html#desktop-file-id) to try.
> +
> +          To define your current desktop environment, run `echo $XDG_CURRENT_DESKTOP`.
> +
> +          The default value is used when the desktop environment is not found in the configuration.

```suggestion
          Configuration options for the Default Terminal Execution Specification.

          The keys are the desktop environments that are matched (case-insensitively) against `$XDG_CURRENT_DESKTOP`,
          or `default` which is used when the current desktop environment is not found in the configuration.
          The values are a list of terminals' [desktop file IDs](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s02.html#desktop-file-id) to try in order of decreasing priority.
```

I intentionally decreased the amount of whitespace, we don't need everything to be on a new line.
