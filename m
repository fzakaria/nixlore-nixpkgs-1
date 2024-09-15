From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sun, 15 Sep 2024 19:42:29 +0000
Message-ID: <340663.rc1760306593@nixpkgs.nixlore.dev>
In-Reply-To: <340663.rc1759722674@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.rc1759722674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1760306593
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

Or at least, I think we should only care about nixpkgs at the start. Otherwise this script becomes way more complicated than it should.

If there are cases where people contribute in other nix projects and still want to be considered active at nixpkgs, we can then add this logic of looking at other places. This is my opinion.
