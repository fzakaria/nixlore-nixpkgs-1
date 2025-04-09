From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Wed, 09 Apr 2025 10:27:29 +0000
Message-ID: <397290.rc2035075526@nixpkgs.nixlore.dev>
In-Reply-To: <397290.rc2034605386@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev> <397290.rc2034605386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#discussion_r2035075526
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/wheel-deterministic-record.patch b/pkgs/development/python-modules/pydantic-core/wheel-deterministic-record.patch
> @@ -0,0 +1,15 @@
> [...]
> +             data = StringIO()
> +             writer = csv.writer(data, delimiter=",", quotechar='"', lineterminator="\n")
> ++            sorted_items = sorted(self._file_hashes.items(), key=lambda x: x[0])
> +             writer.writerows(
> +                 (
> +                     (fname, algorithm + "=" + hash_, self._file_sizes[fname])
> +-                    for fname, (algorithm, hash_) in self._file_hashes.items()
> ++                    for fname, (algorithm, hash_) in sorted_items

Yeah, that's the plan! I was a bit tired when I opened this PR and meant to circle back to propose it upstream after some sleep 😅 I’ll go ahead and open an issue or PR on wheel and link it here once it's up.
