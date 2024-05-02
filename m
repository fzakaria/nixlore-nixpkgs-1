From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] crystal: 1.11 -> 1.14
Date: Thu, 02 May 2024 21:08:15 +0000
Message-ID: <303173.rc1588387609@nixpkgs.nixlore.dev>
In-Reply-To: <303173.patch.032dbc02dea0@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev> <303173.patch.032dbc02dea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173#discussion_r1588387609
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
> @@ -38,6 +38,13 @@ crystal.buildCrystalPackage rec {
>        assetCommitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit -- assets`.strip}" }}'';
>      in
>      ''
> +      # bugfix for crystal_1_12 Time::Span, can be removed when fixed upstream
> +      substituteInPlace src/invidious/yt_backend/proxy.cr \
> +        --replace-fail "opts[:dns_timeout] = @dns_timeout" "opts[:dns_timeout] = @dns_timeout.try(&.to_f)" \
> +        --replace-fail "opts[:connect_timeout] = @connect_timeout" "opts[:connect_timeout] = @connect_timeout.try(&.to_f)" \
> +        --replace-fail "opts[:read_timeout] = @read_timeout" "opts[:read_timeout] = @read_timeout.try(&.to_f)" \

**note:** This is fixed in the latest release https://github.com/iv-org/invidious/releases/tag/v2.20240427 (cf. https://github.com/iv-org/invidious/pull/4570). The file `src/invidious/yt_backend/proxy.cr` was removed entirely upstream.
