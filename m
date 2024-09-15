From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sun, 15 Sep 2024 19:40:22 +0000
Message-ID: <340663.rc1760306186@nixpkgs.nixlore.dev>
In-Reply-To: <340663.rc1759722674@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.rc1759722674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1760306186
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
> @@ -0,0 +1,425 @@
> [...]
> +(def repo-map (edn/read (java.io.PushbackReader.
> +                         (io/reader (io/file graphql-path
> +                                             "repos.edn")))))
> +
> +(def interesting-repo?
> +  (into #{}
> +        (map repo-map)
> +        #_["nix" "nixpkgs"] ; to scope down which repos to look at

There is no reason to assume that if someone contributes to other projects that are related to nix that they're interested in nixpkgs. If they're interested in nixpkgs, they will contribute to nixpkgs.
