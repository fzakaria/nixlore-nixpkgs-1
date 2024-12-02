From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Add the step summary as a comment
Date: Mon, 02 Dec 2024 06:41:31 +0000
Message-ID: <360962.rc1865303075@nixpkgs.nixlore.dev>
In-Reply-To: <360962.patch.83e87bee1cdb@nixpkgs.nixlore.dev>
References: <360962@nixpkgs.nixlore.dev> <360962.patch.83e87bee1cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360962#discussion_r1865303075
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -267,3 +267,13 @@ jobs:
>            GH_TOKEN: ${{ github.token }}
>            REPOSITORY: ${{ github.repository }}
>            NUMBER: ${{ github.event.number }}
> +
> +      - name: Adding comments

I am not so sure about comments here. This will be posted everytime someone pushes to a pull request and a new eval starts. This sounds noisy to me and makes long-running pull requests reviews hard to read. We mostly care for these changes if they are mass rebuilds and for that we have labels.
