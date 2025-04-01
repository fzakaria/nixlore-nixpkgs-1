From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vmagent: 24.11 vmagent is json when it needs to be yaml
Date: Tue, 01 Apr 2025 18:46:43 +0000
Message-ID: <394736.c2770386203@nixpkgs.nixlore.dev>
In-Reply-To: <394736@nixpkgs.nixlore.dev>
References: <394736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394736#issuecomment-2770386203
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the initial report it was minimal cut, likely due to having it open in a terminal, that was shorter than the log. The new log contains everything, but sadly not much more information that is useful.
> 
> At the end its just saying that it can not unmarshal begining with line 1 to some `ScrapeConfig` If the yaml does not contain secrets, you could share it, so that we could take a look, in case there are secrets you could also just change them to placeholder.
> 
> > Thanks for the help, and sorry for the noise!
> 
> You are welcome, from an outside perspective without knowing that it looks strange that its true! with 25.05 (and unstable already), there are some improvements on that side around the vm modules in nixpkgs and vmagent config is also pre-check prior activation (running vmagent with `-dryrun` and failing if it fails), which is a big win

Ultimately it was my problem in the configs https://forge.light.kow.is/kowis-projects/nixos-configuration/commit/6e33f3ed0c5e56c6423428638e3be8a79a6d4385

I had a top level `scrape_configs:` that was not needed as [per a single line in the documentation](https://docs.victoriametrics.com/vmagent/#loading-scrape-configs-from-multiple-files) that I missed several times

That, and the json/yaml confusion I got hung up on.
