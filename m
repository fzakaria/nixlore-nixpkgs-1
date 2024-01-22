From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.0.4 -> 1.1.0-unstable-2024-01-22
Date: Mon, 22 Jan 2024 16:45:13 +0000
Message-ID: <282448.rc1462132349@nixpkgs.nixlore.dev>
In-Reply-To: <282448.rc1461827537@nixpkgs.nixlore.dev>
References: <282448@nixpkgs.nixlore.dev> <282448.rc1461827537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282448#discussion_r1462132349
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
> @@ -1,45 +1,57 @@
> [...]
> -  version = "1.0.4";
> +
> +  # SDR++ uses a rolling release model.
> +  # Choose a git hash from head and use the date from that commit as
> +  # version qualifier
> +  git_hash = "3e58d4ba31eb0e78e85afdd811d80a32249fce19";
> +  git_date = "20240121";
> +  version = "1.1.0-" + git_date;

Done, changed to iso8601 date-format 2024-01-21.

I would _not_ like to drop the 1.1.0 prefix as
  * all [upstreaam packaging](https://github.com/AlexandreRouma/SDRPlusPlus/blob/master/make_debian_package.sh#L11) has the 1.1.0 prefix. The current version is assumed to be [1.1.0 with nightly builds](https://github.com/AlexandreRouma/SDRPlusPlus/releases/tag/nightly)
  * if we ever switch to a stable version 1.2.0, then this would be _smaller_ if we had a version named 2024-mm-dd. Having the current upstream-provided version as prefix makes sure things will work out correctly.
