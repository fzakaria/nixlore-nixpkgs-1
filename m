From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Tue, 08 Apr 2025 06:18:13 +0000
Message-ID: <396749.c2785346617@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#issuecomment-2785346617
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback — here’s some background and clarification regarding this PR.

It took me around two days to complete this work.

It all began with https://github.com/NixOS/nixpkgs/pull/396740, which was initially a simple search-and-replace task. While working on that, I realised it would be more meaningful and semantically correct to replace instances of `rev = ...` with `tag = ...` where applicable.

I started by identifying which fetchers support the `tag` attribute. To my surprise, not all do. The ones I found to support it include `fetchFromGitHub`, `fetchFromGitLab`, `fetchFromGitea`, and `fetchgit`.

While examining `nixpkgs`, I identified several patterns, such as:
```nix
<fetcher> {
  rev = ...;
}
```
```nix
<fetcher> {
  line1;
  rev = ...;
}
```
…and so on.
As you can imagine, writing a single regular expression to cover all possible permutations (rev being the 1st, 2nd, 3rd, etc. attribute) was far too complex. So, I decided to use multiple regular expressions tailored to the position of the `rev` line within the fetcher block.

I used VSCode exclusively for this. A representative search regex I used was something like:
```
fetchFromGitHub \{[\n\s](.*?)[\n\s](.*?)[\n\s](.*?)(rev = "v\$\{version\}";)
```
This would catch examples like:
```nix
fetchFromGitHub {
  owner = "foo";
  repo = "bar";
  rev = "foobar"; # ← this is the relevant line
}
```
The process was iterative:
1. I adjusted the regex by adding/removing `[\n\s](.*?)` blocks to locate patterns where the `rev` line appeared in different positions.
2. I applied similar logic across the other fetchers that support `tag`.

As you can imagine, this required a fair amount of scripting and testing. Once I was satisfied with the results, I pushed the PR.

Regarding the merge: you're absolutely right, and I’ll be more mindful next time. I did ask for feedback in two different Matrix channels and received some responses, but I admit that merging it after only a few hours wasn't ideal.

That said, I was resolving conflicts every 30 minutes due to the size and scope of the change, and feared it would become unmanageable if I delayed further.

I also wish I had a good way to identify which packages required a rebuild, but I didn’t find a straightforward method for this. It would be great to have some documentation on how to do that efficiently.

As a follow-up, I started cleaning up the `doc/` directory as well — you can find the WIP draft PR here: https://github.com/NixOS/nixpkgs/pull/396914.

Thanks again for the feedback — it’s much appreciated.
