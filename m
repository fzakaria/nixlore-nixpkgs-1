From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:37:39 +0000
Message-ID: <272380.rc1428612121@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785073864@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785073864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428612121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/compress-deps-json.py b/pkgs/build-support/gradle/compress-deps-json.py
> @@ -0,0 +1,95 @@
> [...]
> +                st, part3 = part2.split('/', 1)
> +                new_part1 = part1 + '/' + st
> +                if new_part1 not in new_data.keys():
> +                    new_data[new_part1] = {}
> +                new_data[new_part1][part3] = info2
> +        else:
> +            new_data[part1] = info1
> +    data = new_data

I think cleaning this a bit up and adding a few comments for the decisions taken in code wouldn't hurt and make it easier in the future for other people to maintain this.
