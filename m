From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 11:20:57 +0000
Message-ID: <371337.rc1904033843@nixpkgs.nixlore.dev>
In-Reply-To: <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1904033843
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -35,7 +35,28 @@ echo "testBuildFailure: Original builder produced exit code: $r"
>  # -----------------------------------------
>  # Write the build log to the default output
>  #
> -# # from stdenv setup.sh
> +# # based on stdenv setup.sh
> +if [ -f .attrs.sh ] || [[ -n "${NIX_ATTRS_SH_FILE:-}" ]] || [[ -n "${NIX_ATTRS_JSON_FILE:-}" ]]; then

```suggestion
if [ -f .attrs.sh ] || [[ -n "${NIX_ATTRS_SH_FILE:-}" ]]; then
```

I think by the time we get here, `NIX_ATTRS_JSON_FILE` has already been coerced into a `NIX_ATTRS_SH_FILE`?

---

In fact, I think this can actually be:
```suggestion
if [[ -n "${NIX_ATTRS_SH_FILE:-}" ]]; then
```
Since I believe that var is reliably defined in this context?

---

Not sure how best to go about testing this. Do you know of any derivations that'd run into edge-cases here?
