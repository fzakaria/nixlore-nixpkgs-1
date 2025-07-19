From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sat, 19 Jul 2025 22:15:39 +0000
Message-ID: <410741.c3092600731@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3092600731
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider moving issues to somewhere else like gitlab/codeberg/forgejo?

I most support this approach. Having a `git.nixos.org` or using a community-first provider like Codeberg would be far better for the long-term health of the project than freeloading off of Microsoft GitHub and using their brand and network effect for Nix. And as far as I know, Nix doesn't have a professional contract with GitHub. We produce value for GitHub and in the end our voices are treated as "customer complaints" that will be drowned out by the next business decision the shareholders embark on. There's no model of consent with companies like Microsoft and why should we continue to subject users to this? 

GitHub is proprietary and has malicious features like advertising Microsoft products, which is what leads to contributors to using them erroneously (who doesn't love a magic "explain this to me button" when you're in the review tab of a PR). "Pragmatism" thus becomes apologia for the harm that GitHub produces from its stranglehold on software development which demotivates community-wide efforts to develop a solution. 

As a note, Guix has moved to Codeberg away from the previous debbugs interface and you can find their reasoning [here](https://archive.softwareheritage.org/browse/content/sha1_git:4d78cab341653e17db5f09beaf425f9634b5e81e/?origin_url=https://git.savannah.gnu.org/git/guix/guix-consensus-documents.git&path=002-codeberg.md "link to document containing the details to switch to codeberg"). Specifically I want to highlight the promise of federation and what that could bring for Git forges as a whole as we solve the obtuseness of email-patch workflows without the network trap of account-based forges. Note that this goal of democratizing git forges can't come to fruition if large projects like ours don't bring their reputations with it. 

And as another note we can (and IMHO *will*) see a future where `github.com` stops working for users in the Global South or becomes degraded (see https://github.com/NixOS/nixpkgs/pull/409110#pullrequestreview-2864799032 for where I'm coming from). Not taking the issue of moving away from GitHub as a urgent point of discussion echoes EuroUS chauvinism that is absolutely pervasive in the field of computer science both inside Nix and outside (I'm sure that no one wants a repeat of Anduril from last year).

***

Now specifically regarding LLMs: here's a hypothetical:

> I invented this program called `nix-create` that automagically creates patches for you. Except, you all aren't allowed to see how I made this program. I'm also selling this program as a network service so none of you can get a copy of this program and I will force you to pay large sums of money in promise of even better versions of `nix-create` I also claim that people who don't use my program will fall behind and be worse than the people who do. Again, none of you are allowed to audit `nix-create` since despite Nix being open source, `nix-create` can't be because then all of you would steal the magic of `nix-create` for yourself and how would I make money?
>  
> Now there is a program called `open-nix-create` but to actually use it effectively you need to invest large sums of money in hardware and operating costs: plus it just isn't that good as `nix-create` so why not pay for my program instead (oops sorry, I meant, pay for the output of my program).
>  
>  I know `nix-create` will replace all programmers and change the world, but for now, it's not perfect, but you'll have to deal with it, besides, if you don't use it, you're falling behind. Also, I have billions of dollars, so we'll make sure that `nix-create` is run for every user, even if they didn't want it or are misled by it. 

In what world does that sound not like an ethics nightmare scenario? If LLMs were allowed (and for the sake of argument they did as they were advertised to do), that would just create a scenario where LLM developers would have a *significant* advantage over people who can't pay or refuse to pay for it. What about all the negative externalities? Should everyone commit part of their salaries to paying for LLMs? Should we start a LLM developer fund where people donate to NixGPT?

I don't need a super computer to run GNU Emacs to edit code, use Mozilla Firefox to access GitHub, and use a open source LSP server like nixd and many other tools (including accessing public community infra like nixos's hydra instance). All of this is possible on low-end consumer hardware and this is what GNU/Linux can pride itself for enabling. LLMs seem to run counter to the values that started these free operating system communities in the first place.  

I propose the Loupe approach (incorporated by other projects under the GNOME banner as well): https://discourse.gnome.org/t/loupe-no-longer-allows-generative-ai-contributions/27327

> This project does not allow contributions generated by large languages models (LLMs) and chatbots. This ban includes, but is not limited to, tools like ChatGPT, Claude, Copilot, DeepSeek, and Devin AI. We are taking these steps as precaution due to the potential negative influence of AI generated content on quality, as well as likely copyright violations.
>  
> This ban of AI generated content applies to all parts of the projects, including, but not limited to, code, documentation, issues, and artworks. An exception applies for purely translating texts for issues and comments to English.
>  
> AI tools can be used to answer questions and find information. However, we encourage contributors to avoid them in favor of using [existing documentation](https://developer.gnome.org/) and our [chats and forums](https://welcome.gnome.org/). Since AI generated information is frequently misleading or false, we cannot supply support on anything referencing AI output.


Also! This hypothetical would not affect in any way currently existing or future package submissions to nixpkgs that deal with machine learning, LLMs or AI. That is separate from this proposal.
