From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Sun, 14 Sep 2025 16:08:28 +0000
Message-ID: <334680.c3289656429@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3289656429
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Documentation generation. We need to turn a `mkField` into an artifical option for `optionAttrSetToDocList'` or look for another docs solution

We chatted a bit about this at NixCon. We already have multiple representations for things that "are" options in one way or another. Allowing fields to be represented in the documentation-flavored option representations sounds more than ok to me. Ultimately the UX is pretty much the same, whether it was originally a field or `mkOption` option, so it makes sense to union them into a single documentation-oriented representation. In practice I think this means mostly transforming field documentation into option documentation, and that's ok.
