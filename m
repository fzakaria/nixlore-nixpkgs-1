From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Thu, 17 Oct 2024 20:44:50 +0000
Message-ID: <349360.rc1805412598@nixpkgs.nixlore.dev>
In-Reply-To: <349360.r2376259821@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.r2376259821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1805412598
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py b/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py
> @@ -0,0 +1,223 @@
> [...]
> +
> +def load_file(path: str) -> dict:
> +    with open(path, "rb") as f:
> +        return tomli.load(f)
> +
> +
> +def parse_git_source(source: str):
> +    matches = re.match('git\\+([^?]+)(\\?(rev|tag|branch)=(.*))?#(.*)', source)

You may want to extracat the regex to a explicit named constant, and apply `re.compile` to it
