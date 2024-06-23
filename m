From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running `dbt init` in nix shell fails due to file permissions.
Date: Sun, 23 Jun 2024 18:11:25 +0000
Message-ID: <321808.c2185258275@nixpkgs.nixlore.dev>
In-Reply-To: <321808@nixpkgs.nixlore.dev>
References: <321808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321808#issuecomment-2185258275
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is most likely because this:
https://github.com/dbt-labs/dbt-core/blob/2bae05b8ed5c4e02c0575fc0a99e52ca6e4a8234/core/dbt/task/init.py#L53-L62
takes this directory (shipped inside package):
https://github.com/dbt-labs/dbt-core/tree/2bae05b8ed5c4e02c0575fc0a99e52ca6e4a8234/core/dbt/include/starter_project
and copies it over to where you run `dbt init`.
After that it tries to write something to `dbt_project.yml` inside that copy:
https://github.com/dbt-labs/dbt-core/blob/2bae05b8ed5c4e02c0575fc0a99e52ca6e4a8234/core/dbt/task/init.py#L287-L288

With `nix` source of that directory is inside `/nix/store` with no write permissions, so it is copied that way:
```text
ll /nix/store/7dkdnl4hbh9nbf88i999lllqcb6i0rdx-python3.11-dbt-core-1.7.14/lib/python3.11/site-packages/dbt/include/
dr-xr-xr-x    - root  1 Jan  1970 global_project/
dr-xr-xr-x    - root  1 Jan  1970 starter_project/
.r--r--r-- 1.5M root  1 Jan  1970 index.html
.r--r--r-- 4.8k root  1 Jan  1970 README.md
```
