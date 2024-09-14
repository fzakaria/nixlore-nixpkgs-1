From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sat, 14 Sep 2024 11:42:57 +0000
Message-ID: <340663.rc1759722674@nixpkgs.nixlore.dev>
In-Reply-To: <340663.patch.92b63881fea4@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.patch.92b63881fea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1759722674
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

Why is this commented out? I don't really think we care if someone is active in other repos.
