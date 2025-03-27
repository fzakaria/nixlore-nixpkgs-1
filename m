From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 16:07:23 +0000
Message-ID: <393448.rc2017025501@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2017025501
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

> That said, if you'd like to contribute, it's important to follow the conventions currently in place.

It's also important to communicate established conventions in the first place. That's all we're doing here. But, "get in line if you want to contribute" probably isn't what you want to say, since you're admitting that an RFC has the potential to change the way things are done. Probably "get in line if you want your contributions merged quicker or with less back and forth, otherwise halt on an RFC related to your concerns" is what you actually want to say, here, @drupol.

> If you disagree with them, there are two constructive options: either you choose not to contribute, or you try to improve the situation through the usual processes... for example, by opening an RFC.

I'd argue that choosing not to contribute is not constructive. I think there's a 3rd option which I've brought up but which isn't mentioned, here: "Document the conventions mentioning advantages/disadvantages to recycle the arguments". If someone could've just linked me to a paragraph in the `nixpkgs` manual explaining why tags are preferred to revisions then we could have saved a bunch of energy. I'd prefer that.

> To be clear: I absolutely don't want you to stop contributing. Contributions are always welcome and valued.

Thanks! I wasn't under the impression that anyone wanted me to stop contributing. I _did_ get the impression that there were "ways of doing things" without an atomically-provided (it came piecemeal from different folks) technical rationale for _why_ and _if_ we deviate from the `nixpkgs` things that everyone-does-but-not-everyone-knows-why-we-do-them. This thread has been useful to flesh out some of that rationale which would support documentation describing why tags are preferable to explicit revisions.

> But please try to understand that we can't reopen every decision (right or wrong) every time it's encountered in a PR. 

Sure, I understood that already. There was a similar issue around parameter ordering, below, that I didn't contend. I don't even think I said that you all can reopen every decision every time it's encountered....

> If we’re using tag, it’s because valid reasons led to that choice.

It's possible. We should talk about it if it's not already expressly written down somewhere for package authors, though. Everyone who took the time to explain _why_ tags are preferable to unambiguous revisions did so because there wasn't an authoritative reference already explaining this. If it's so important then it should be publicly documented. If it's not important then no one should be talking much about it.

> If you disagree with it, this PR is not the right place to challenge that — it should be raised through the proper channels.

Where is it expressed that PRs are not the right place to discuss why certain undocumented conventions are established/right? I've never heard that. And, I've seen plenty of discussion on PRs about how things should be done, even for established conventions.

An RFC as a "request for comment" could make sense. But, I had a feeling there was already enough rationale that I didn't understand (like upgrade bot limitations and the equivalence of force-pushing between tags and revisions) that could provide a good case for _why_ tags should be used (or are preferable). So, opening an RFC for something that almost everyone agrees on and for which there are already established rationale seems like a bad idea. Better just to communicate the rationale if/when the topic arises naturally, seems. To beat a dead horse: Hopefully this rationale lives in a centralized, public location in the future so that this communication burden doesn't fall on PR respondents.

> Thanks for your understanding.

Likewise!
