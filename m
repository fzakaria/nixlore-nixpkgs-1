From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sun, 15 Sep 2024 21:59:25 +0000
Message-ID: <340663.rc1760353952@nixpkgs.nixlore.dev>
In-Reply-To: <340663.rc1759722674@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.rc1759722674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1760353952
X-GitHub-Login: bendlas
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

> Otherwise this script becomes way more complicated than it should.

How so? Can you think of a case that would be complicated?

Making this decision feels like a political one, and I don't feel comfortable making it as part of this PR, but I can implement a `--nixpkgs-only` flag, if to make it easier to play around with this option.
