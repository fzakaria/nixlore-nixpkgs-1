From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coredns: allow specifying position for externalPlugins
Date: Tue, 20 May 2025 07:02:50 +0000
Message-ID: <360798.rc2097139033@nixpkgs.nixlore.dev>
In-Reply-To: <360798.patch.b2b51acb41c3@nixpkgs.nixlore.dev>
References: <360798@nixpkgs.nixlore.dev> <360798.patch.b2b51acb41c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798#discussion_r2097139033
X-GitHub-Login: FliegendeWurst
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

does the sed invocation fail if the other plugin isn't found?
