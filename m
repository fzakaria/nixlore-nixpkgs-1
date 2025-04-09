From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Wed, 09 Apr 2025 06:56:36 +0000
Message-ID: <397290.rc2034605386@nixpkgs.nixlore.dev>
In-Reply-To: <397290.r2752239078@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev> <397290.r2752239078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#discussion_r2034605386
X-GitHub-Login: raboof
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

Could you discuss/propose this patch upstream as well?

I see https://github.com/pypa/wheel/issues/183 mentions wheel *should* already make the ordering deterministic, though sadly I can't find 4081620073cf527195e696d646c601fc834bdf3e
