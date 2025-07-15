From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 19:48:40 +0000
Message-ID: <425449.rc2208515397@nixpkgs.nixlore.dev>
In-Reply-To: <425449.rc2208475077@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.rc2208475077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208515397
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -0,0 +1,188 @@
> [...]
> +    results.forEach(({ severity, message, diff }) => {
> +      if (severity == 'info') return
> +
> +      core.summary.addRaw('<blockquote>')
> +      core.summary.addRaw(
> +        `\n\n[!${severity == 'warning' ? 'WARNING' : 'CAUTION'}]`,
> +        true,
> +      )

> it may be possible to use a more specific `core.summary` function. To do so, we'd probably have to build the string first, then pass it to the appropriate function after.

Yeah, I looked into that earlier as well - and that part is really annoying. This `core.summary` stuff doesn't compose at all... so I didn't go that way.

> I don't think it is correct to put `[!WARNING]` within a `<blockquote>` tag.

I tested it and it works, when you do this:
```
<blockquote>

[!WARNING]
danger danger
</blockquote>
```
The important part is the blank line there, then it works.

<blockquote>

[!WARNING]
danger danger
</blockquote>

The advantage here is, that we don't need to prepend `> ` to all lines, which complicates the code (and costs more of the 10k bytes just for that).
