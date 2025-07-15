From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 19:27:47 +0000
Message-ID: <425449.rc2208475077@nixpkgs.nixlore.dev>
In-Reply-To: <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208475077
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

I don't think it is correct to put `[!WARNING]` within a `<blockquote>` tag. GFM alerts do not render as HTML blockquotes:

https://github.com/user-attachments/assets/8af60b05-a81a-45a2-b084-8007e6ae50c8

IIUC, the previous impl using markdown's `>` prefix syntax was correct for both the blockquote and alert (admonition) cases. Is that syntax more complex to achieve in markdown?
