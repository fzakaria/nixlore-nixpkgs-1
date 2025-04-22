From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Tue, 22 Apr 2025 14:53:46 +0000
Message-ID: <400799.rc2054297971@nixpkgs.nixlore.dev>
In-Reply-To: <400799.rc2054170140@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.rc2054170140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2054297971
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -4,16 +4,44 @@
> [...]
> +let
> +  loosenNumpy =
> +    p: pattern:
> +    p.overridePythonAttrs (old: {
> +      postPatch =
> +        (old.postPatch or "")
> +        # Extra empty line is here due to potential last line of existing
> +        # postPatch ending with `\`.

> Where is that the case? Should be fixed.

In `pandas`. I was thinking about this at first, but then I realized it would cause > 1000 rebuilds...
