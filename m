From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Thu, 02 May 2024 14:28:12 +0000
Message-ID: <308348.r2035914810@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#pullrequestreview-2035914810
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@RyanGibb it looks better overall, but it doesn't make sense to put the `finalAttrs` commit at the end. It makes much more sense to put it before the `withRuby && withVim` commit, as it makes the overall complexity of the diffs much cleaner.

Also, the explanation in the commit message about the removal of the `ruby` output is not phrased well. I'd write it as follows (format it of course to Git commit messages' 80 characters format:

> We removed the ruby output so we will be able to reference the ruby files from the vim plugin, which is in `$out`. If we try to reference $ruby from $out we get a cyclic dependency.

No need to mention the idea of duplicating `$ruby` and `$out`, if you don't explain why you don't do that :).
