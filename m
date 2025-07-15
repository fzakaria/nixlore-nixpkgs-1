From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 19:58:15 +0000
Message-ID: <425449.rc2208534969@nixpkgs.nixlore.dev>
In-Reply-To: <425449.rc2208475077@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.rc2208475077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208534969
X-GitHub-Login: MattSturgeon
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


> The advantage here is, that we don't need to prepend `> ` to all lines, which complicates the code (and costs more of the 10k bytes just for that).

Yes, I figured that was the motivation.

> > I don't think it is correct to put `[!WARNING]` within a `<blockquote>` tag.
>
> I tested it and it works, when you do this:
>
> ```
> <blockquote>
> 
> [!WARNING]
> danger danger
> </blockquote>
> ```
Ah, looking at the final render, it still matches my earlier inspection. I.e. even though you used `<blockquote>` in your markdown, the final HTML doesn't have a `<blockquote>`.

I guess GFM's parser is tokenising in a way that doesn't really distinguish between `<blockquote>` and `> `, which works well for us in this instance.

---

Given this behaviour is kinda unintuitive and potentially reliant on implementation details of GitHub's markdown parsing, I think we should add a comment explaining that, although we are using a `<blockquote>` tag, the final rendering will only be a blockquote if we don't add the alert syntax. Ideally this would note/hint/imply that we are probably reliant on GFM's impl details.
