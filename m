From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Wed, 02 Jul 2025 19:53:56 +0000
Message-ID: <421839.rc2180861891@nixpkgs.nixlore.dev>
In-Reply-To: <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2180861891
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -367,46 +367,70 @@ jobs:
> [...]
> -                  // an overlap between runs.
> -                  page: (total_runs % Math.ceil(total_items / 100)) + 1
> -                })).data
> +                  after: cursor
> +                })
> +
> +                // Regex taken from:
> +                // https://github.com/octokit/plugin-paginate-rest.js/blob/8e5da25f975d2f31dda6b8b588d71f2c768a8df2/src/iterator.ts#L39-L41

Perhaps in this case we should also copy some of the upstream comments? At least enough to know what the header usually looks like without having to follow the octokit link.
```js
// `response.headers.link` format:
// '<https://api.github.com/users/aseemk/followers?page=2>; rel="next", <https://api.github.com/users/aseemk/followers?page=2>; rel="last"'
// sets `url` to undefined if "next" URL is not present or `link` header is not set
```
We should adapt it to fit what we _actually_ expect, though; i.e. `after` instead of `page` and the correct `nixos/nixpkgs/issues` endpoint rather than `users/aseemk/followers`

---

Just an aside; parsing this with a regex is horrible, even if that _is_ what the official JS bindings do internally... The purist in me _really_ wants to find a more robust and maintainable approach; such as split "cursors" by `,`, then deserialise each cursor to an object (`{ link: 'https://...', rel: 'next' }`), then select the one labelled `rel: 'next'`... But I appreciate a workflow script _isn't_ the place to write such an implementation :joy:
