From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coredns: allow specifying position for externalPlugins
Date: Sun, 25 May 2025 23:46:37 +0000
Message-ID: <360798.rc2106340698@nixpkgs.nixlore.dev>
In-Reply-To: <360798.rc2097139033@nixpkgs.nixlore.dev>
References: <360798@nixpkgs.nixlore.dev> <360798.rc2097139033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798#discussion_r2106340698
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -53,7 +34,35 @@ buildGoModule rec {
> [...]
> +          formatPlugin = { name, repo, ... }: "${name}:${repo}";
> +        in
> +        if position == "end-of-file" then
> +          "echo ${formatPlugin plugin} >> plugin.cfg"
> +        else if position == "start-of-file" then
> +          "sed -i '1i ${formatPlugin plugin}' plugin.cfg"
> +        else if lib.hasAttrByPath [ "before" ] position then
> +          "sed -i '/^${position.before}:/i ${formatPlugin plugin}' plugin.cfg"

Just pushed a change that stops the build if we're unable to insert a plugin before or after another plugin.
