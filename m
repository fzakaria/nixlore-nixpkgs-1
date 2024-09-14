From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sat, 14 Sep 2024 11:32:29 +0000
Message-ID: <340663.rc1759721338@nixpkgs.nixlore.dev>
In-Reply-To: <340663.patch.92b63881fea4@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.patch.92b63881fea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1759721338
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
> @@ -0,0 +1,425 @@
> [...]
> +        (fs/file wd "../..")))))
> +
> +;; (println "graphql path:" graphql-path)
> +
> +(defn get-access-token
> +  "GitHub access token lookup"
> +  []
> +  (or (System/getenv "ACCESS_TOKEN")

`GITHUB_TOKEN` is generally the environment variable used for those tokens (do a `grep` in nixpkgs you will see there are lots of usages already), so instead of inventing another env variable I think it is better to just reuse that one.
