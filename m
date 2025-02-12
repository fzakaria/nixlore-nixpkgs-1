From: "pedrohms" <pedrohms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: signon-plugin-oauth2
Date: Wed, 12 Feb 2025 14:31:14 +0000
Message-ID: <263299.c2653880476@nixpkgs.nixlore.dev>
In-Reply-To: <263299@nixpkgs.nixlore.dev>
References: <263299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263299#issuecomment-2653880476
X-GitHub-Login: pedrohms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also interested in this and was surprised to see that this issue had been open for almost a year (it just turned one a couple days ago). It turns out there are multiple required pieces missing for enabling KIO GDrive:
> 
>     * A wrapper for signond
> 
>     * signon-plugin-oauth2 (as mentioned by [@niknetniko](https://github.com/niknetniko))
> 
>     * signon-ui (also inexplicitly missing)
> 
> 
> This is a known issue to some extent based on [this](https://github.com/NixOS/nixpkgs/blob/32e940c7c420600ef0d1ef396dc63b04ee9cad37/pkgs/kde/gear/signon-kwallet-extension/default.nix#L14C22-L14C72) comment in signon-kwallet-extensions. The package is effectively useless without a wrapped signond despite someone having gone through the effort of packaging it.
> 
> That being said, I've managed to hobble together some working derivations in this [gist](https://gist.github.com/oabdellatif/5b6f99a7c1d7e006fb046de485885339) and am now able to sign into my Drive! 🎉 This is based on what's working in Arch and my cursory understanding of Nix, so I'd appreciate any feedback. Note the withOAuth2 and withKWallet attributes need to be overridden.
> 
> I would appreciate if someone more knowledgeable can use these changes as a base for a PR, as this is long overdue for being fixed in my opinion.

Hi. Im trying use your code but I'm getting infinite recursion error. Can you give me a tip ? I import only the signond.nix file, but I tried each other two.
