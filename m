From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Thu, 29 May 2025 08:11:41 +0000
Message-ID: <373527.c2918658257@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527#issuecomment-2918658257
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I'm not sure if this PR as-is is a good idea, the motivation seems missing, and there is a good reason for not wanting to request code owners from parent folders: It allows somebody to delegate a part of a folder to somebody else, without needing to get pings for it, and I think such localised ownership is generally what we want.

I like the idea in principle, but it doesn't work in practice. I really doubt that this was intended as is:

```
/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther
/.github/workflows/check-format.yml     @infinisil @wolfgangwalther
/.github/workflows/codeowners-v2.yml    @infinisil @wolfgangwalther
/.github/workflows/nixpkgs-vet.yml      @infinisil @philiptaron @wolfgangwalther
```

Clearly, the NixOS/security team (and others interested in CI / workflows) have been added to `/.github/workflows` because they want to oversee **all** CI stuff. In https://github.com/NixOS/nixpkgs/pull/322512/files#diff-3d36a1bf06148bc6ba1ce2ed3d19de32ea708d955fed212c0d27c536f0bd4da7, you added the `check-format` line. The commit is about adding you as the code owner for the format workflow, where you had **not** been part of the more general workflows line. So the intent was for you, @infinisil, to own the check-format file. But was the intent to **take ownership for that file away from all the others listed above**? Neither the commit, nor the PR say anything about that. It was not discussed at all, so I **strongly** believe that this was by accident. You can also see that there *was* a [discussion](https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1653762480) about the newly added `shell.nix` file, in which @mweinelt asks to add the security team.

The most likely case that happened there is, that nobody realized that this would take ownership/pings **away** from the existing owners for the format workflow.

While it's nice to have a feature to delegate / remove ownership in subfolders from those maintaining the parent folder, the unintuitive way that codeowners does it, is not helpful at all. The codeowner syntax has one major problem in that **rules can affect other rules**. We have those workflows lines lined up nicely here, so **if** we know about the implications of this, we can see it. But if somebody added a new workflow line at the bottom of the file it's likely that nobody would see the implications this has. Rules really need to be independent. And then flexible enough to explicitly exclude some files that you don't want to own, even when owning the parent folder.

> By reusing GitHub's logic, we benefit [...] and expertise from those who know it already and don't need to learn something new.

I'd argue that the number of people really knowing how OWNERS files work is considerably smaller than those who know how.. Nix works given our context. Also, learning about Nix (and for example filesets, given my idea in #411409) would be much more beneficial to those who know neither, compared to learning about an OWNERS file syntax.

But do we really know how this works? Given that [@philiptaron as the owner of the OWNERS file can't really say, yet, whether there are actual differences between the different styles we use](https://github.com/NixOS/nixpkgs/pull/410455#pullrequestreview-2866352002)... (and neither can I, absolutely no offense here).

> I'm interested in seeing a more Nix-based approach though, in particular one where you can declare ownership of directories/files right next to those directories/files, so that people don't need to edit a single central owners file for that.

Hm. My approach would still go towards a central owners file, but I will think about how a more localized version could look like.
