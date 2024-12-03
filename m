From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add Nixpkgs lib-tests workflow
Date: Tue, 03 Dec 2024 13:27:55 +0000
Message-ID: <361447.rc1867722582@nixpkgs.nixlore.dev>
In-Reply-To: <361447.patch.6da0724cf33c@nixpkgs.nixlore.dev>
References: <361447@nixpkgs.nixlore.dev> <361447.patch.6da0724cf33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361447#discussion_r1867722582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval-lib-tests.yml b/.github/workflows/eval-lib-tests.yml
> @@ -0,0 +1,24 @@
> +name: "Evaluate Nixpkgs lib-tests"
> +
> +permissions:
> +  contents: read
> +
> +on:
> +  pull_request_target:

Maybe we only want this if `./lib` changes? It should be self-contained. Also probably maybe it shouldn't be build on staging because it depends on pkgs. Also I think we can pass this in parameter?
