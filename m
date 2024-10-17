From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Thu, 17 Oct 2024 20:45:31 +0000
Message-ID: <349360.rc1805413303@nixpkgs.nixlore.dev>
In-Reply-To: <349360.r2376259821@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.r2376259821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1805413303
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py b/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py
> @@ -0,0 +1,223 @@
> [...]
> +
> +
> +def parse_git_source(source: str):
> +    matches = re.match('git\\+([^?]+)(\\?(rev|tag|branch)=(.*))?#(.*)', source)
> +    if matches is None:
> +        raise Exception(f"Unable to process git source: {source}")
> +    url, _, type_, value, git_sha_rev = matches.groups()
> +    return {"url": url, "type": type_, "value": value, "git_sha_rev": git_sha_rev}

what about using `m.groupdict()` along named capture groups?
Python support named groups via `(?P<name>...)`
