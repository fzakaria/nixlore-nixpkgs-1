From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 15:04:57 +0000
Message-ID: <393448.rc2016888239@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2016888239
X-GitHub-Login: johnrichardrinehart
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

> It is 1:m for m ∈ {0, 1}, since commits can be amended and force-pushed as well, and I don't really see how getting a 404 instead of a hash mismatch in case upstream does git things they are not supposed to do is better.

The case of amending a commit is interesting, actually. You could amend the _source_ which should change the hash and the revision (keeping the 1:1 correspondence). But, thinking more about it, you could also change the _message_ which would affect the revision but _not_ the _source's hash_. So, I guess the case of \<git revision\>:\<source hash\> is  m:1 (1:1 just being a special case of no only-amended-message). And, @antonmosich, I guess you're talking about remote garbage collection when you say something like "\<git revision\>:\<source hash\> can be 1:0". And, that makes sense - it's basically the same as a force-pushed tag once garbage collection has occurred. In the case of a garbage-collected commit that wouldn't be any better - I agree.

> Force-pushing tags is generally regarded as bad practice and shouldn’t be considered “normal”, ever.

@drupol Sure, that may be hive-mind practice in certain circles. My point is that you can't control how other people behave, really, in their upstream projects and, honestly, I find all these claims of "normalcy" and "best practices" a bit colonialist-flavored and judgmental. We should encourage and accept people in whichever ways they develop their software without near-moral criticisms. So, I'd prefer if we can keep the analysis purely technical and not subjectively motivated.

> Using tag = <tag> may have certain drawbacks, but it has the important advantage of making it evident when a tag has been force-pushed, which should be treated as a red flag. In recent years, the Nix community has often responded to such incidents by opening an issue on the upstream repository to ask why the tag was changed.

Okay, but you could respond in the same way with a force-pushed commit, though, since they're effectively the same thing. The community could respond to force-pushed commits in the same way as they respond to force-pushed tags.

> Pretty normal for some projects to force-push tags

Force-pushing tags is generally regarded as bad practice and shouldn’t be considered “normal”, ever.

Using tag = <tag> may have certain drawbacks, but it has the important advantage of making it evident when a tag has been force-pushed, which should be treated as a red flag. In recent years, the Nix community has often responded to such incidents by opening an issue on the upstream repository to ask why the tag was changed.

> So, could you please use tag here? If you feel strongly against it, feel free to open an issue on the nixpkgs project so we can properly address your concern.

I don't feel strongly against it. I feel weakly against it, for exactly the reason that a commit is less ambiguous than a tag regarding which checkout each is intended to point to. But, considering that update tooling will struggle with revision-pinned sources and considering that force-pushed commits potentially run into the same problems as force-pushed tags (albeit that `git` garbage collection is an unpredictable beast in terms of _when_ a force-pushed commit will 404) and considering that there's a general preference within `nixpkgs` to use tags whenever they _do_ exist, the balance definitely tips in the favor of tags over a `git` revision.

I'll try to find some time to jot some things in the `nixpkgs` manual since I didn't see anything about this, there. If someone knows where this imposition is already recorded then please point me in the right direction.
