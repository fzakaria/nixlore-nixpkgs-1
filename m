From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coredns: allow specifying position for externalPlugins
Date: Tue, 20 May 2025 07:02:20 +0000
Message-ID: <360798.rc2097138153@nixpkgs.nixlore.dev>
In-Reply-To: <360798.patch.b2b51acb41c3@nixpkgs.nixlore.dev>
References: <360798@nixpkgs.nixlore.dev> <360798.patch.b2b51acb41c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798#discussion_r2097138153
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -53,7 +34,35 @@ buildGoModule rec {
> [...]
> +      (lib.concatMapStringsSep "\n" (
> +        plugin:
> +        let
> +          position = plugin.position or "end-of-file";
> +          formatPlugin = { name, repo, ... }: "${name}:${repo}";
> +        in
> +        if position == "end-of-file" then
> +          "echo ${formatPlugin plugin} >> plugin.cfg"

```suggestion
          "echo '${formatPlugin plugin}' >> plugin.cfg"
```
not sure if this would be a problem in practice
