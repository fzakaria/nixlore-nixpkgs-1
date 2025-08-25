From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.minimal-tmux-status: init at 0-unstable-2025-06-04
Date: Mon, 25 Aug 2025 09:57:00 +0000
Message-ID: <420215.rc2297667194@nixpkgs.nixlore.dev>
In-Reply-To: <420215.patch.e5eda90da8e8@nixpkgs.nixlore.dev>
References: <420215@nixpkgs.nixlore.dev> <420215.patch.e5eda90da8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420215#discussion_r2297667194
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -451,6 +451,33 @@ in
>      };
>    };
>  
> +  minimal-tmux-status = mkTmuxPlugin {
> +    pluginName = "minimal-tmux-status";
> +    rtpFilePath = "minimal.tmux";
> +    version = "unstable-2025-06-04";

```suggestion
    version = "0-unstable-2025-06-04";
```
Please review the [package versioning guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning):
- The version attribute _must_ start with a digit.
- If we're tracking a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the fetched commit. The date must be in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) "YYYY-MM-DD" format.
  - If a project has no suitable preceding releases, then the latest upstream version in the above schema should be `0`.
