From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Fri, 28 Mar 2025 14:59:34 +0000
Message-ID: <393448.rc2018842853@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2018842853
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule {
> +  pname = "opkssh";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "openpubkey";
> +    repo = "opkssh";
> +    rev = version;

I was reading this huge thread again today and wanted to post a last comment, hope it summarises what I think.

> Tags can change which revision they point to (git push --tags --force) so I rev-pinned this source.

You're right that tags can be force-pushed, but this is widely recognised as a bad practice, and it is exceedingly rare for reputable upstream projects. Furthermore, Nix ensures immutability through the SHA256 hash of the source, which protects against any tag tampering — the derivation will simply fail if the tag’s content no longer matches the hash. So, the system already safeguards against this scenario.

> I'd rather have stronger guarantees.

Using commit hashes may appear to offer stronger guarantees, but the benefit is largely illusory. 
Nix’s hash-based validation acts as the real safeguard. The "stronger guarantee" in practice comes from the hash, not from choosing `rev` over `tag`.

> The benefit is that revisions unambiguously point to a specific changeset – tags don’t.

Technically correct. Revisions map directly to a commit, while tags are symbolic references. However, in the context of Nixpkgs, the practical benefit of using tags far outweighs this theoretical clarity. Tags allow for better traceability of release versions, easier updates via automation, and clearer semantics for users. Nix already guarantees source integrity through the hash (see previous point), which resolves ambiguity.

> Pinning by commit hash instead of a tag is not common in nixpkgs afaik.

That's correct and for a good reason. Using tags aligns with the behaviour of automated tooling (nix-update, bots like ryantm’s, etc.), simplifies version tracking, and is consistent with the vast majority of packages in the ecosystem. It's not about personal preference, it is about project-wide maintainability and long-term scalability.

> If someone else takes over maintenance and wants to switch to tag-pinned revisions then fine

The concern here is not really about personal preference of individual maintainers, but about the consistency and coherence of the repository. Diverging from established patterns increases maintenance complexity for others down the line. Nixpkgs is a collective effort and individual decisions affect the whole.

> Pretty normal for some projects to force-push tags

Again, I repeat but this statement is problematic. Force-pushing tags is widely considered a harmful practice, not just in Nixpkgs, but across software engineering in general. While we can't control upstream behaviour, we can establish conventions in `nixpkgs` that respond sanely when bad upstream practices do occur, and that’s what tag **with** a hash achieves.

> I think we need to give maintainers a bit of flexibility

Flexibility is important, within reason. But conventions exist precisely to reduce friction, especially in a massive codebase like this project. Granting every maintainer the freedom to diverge from conventions without broader justification leads to fragmentation, tooling issues, and greater onboarding overhead. When a strong and documented convention exists (such as `use tags when they exist`), it should be followed.

> We should talk about it if it’s not already expressly written down somewhere

Absolutely agree. Documentation needs improvements and maintainers/committers are here to help contributors to follow the best practices and what has been agreed, eventually without having the proper documentation yet.
