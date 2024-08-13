From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Tue, 13 Aug 2024 08:25:12 +0000
Message-ID: <329226.c2285659594@nixpkgs.nixlore.dev>
In-Reply-To: <329226@nixpkgs.nixlore.dev>
References: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226#issuecomment-2285659594
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that is a bit difficult is the standard target features. Polars is quite depended on CPU extensions. The target features enabled by default are listed [here](https://github.com/pola-rs/polars/blob/fac700d9670feb57f1df32beaeee38377725fccf/.github/workflows/release-python.yml#L148). There is also an `polars-lts-cpu` package that does not include these target cpu extension for older cpus.

In general, I would say that these features should be enabled for this package. The performance difference is quite clear.
