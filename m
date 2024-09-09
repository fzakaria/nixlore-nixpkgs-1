From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add serviceDefaults
Date: Mon, 09 Sep 2024 19:43:52 +0000
Message-ID: <340197.c2338941628@nixpkgs.nixlore.dev>
In-Reply-To: <340197@nixpkgs.nixlore.dev>
References: <340197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340197#issuecomment-2338941628
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil 
Honestly, I hadn't yet seen that pattern when writing this PR (a testament to the lack of documentation and visibility), and I agree there is no reason that couldn't work for my situation. Three notes:
1) `mkDefault` is not directly equivalent to setting the actual option default, this could cause confusing behavior for less informed individuals if the option you provided becomes the recommended option
2) I really think the advantage of the implementation I provided is that it *does* directly affect the option default, providing the most consistent behavior with other options.
3) Even if the proposed technique had more visibility and documentation, it would never be close to as well/self documented as simply seeing (or even getting autocomplete with LSP) the `serviceDefaults` option right along side all the other pam options (IMHO)

Overall, though, I think the solution you provided is enough of a solution as to make this PR not necessary, but without some improvements to the pattern it is quite confusing (you are directly manipulating the module system's inner workings just to set a setting, which I feel should simply be an option exposed as with all other options).

***Edit***:
I think there is reflected here one of the dualities of NixOS I often run across: People who use NixOS...
-  are very much power users and accept that at least some of their time will be dedicated to managing their system
- want to be able to introduce and recommend NixOS to less technical people, or people who don't want time "wasted" vs just using docker or some other option they consider more efficient

In this specific case, there is maybe not an enormous impact, but making things like directly interacting with the module system a recommendation will have a lasting impact, as more and more modules will adopt that style of configuration, which I believe is antithetical to the second point mentioned above. I appreciate that edge cases are edge cases, but this PR is an example where a relatively small addition completely eradicates the need for that workaround, for anyone else. The direct cost is higher eval time (I presume) and more complex modules.

NixOS will never be a simple or non technical solution, but being able allowing people to flexibly configure their systems with the simple ease of *trivial* nix expressions, I feel is overall a desirable goal. On the flip side allowing people to get further into the NixOS ecosystem without using anything *but* trivial nix expressions will likely lead to them hitting a cliff when they inevitably need/want to do something more powerful, and so there is a good argument that modules should remain concerned with automating aspects of the software/service (such as PAM config files), versus trying to cover the automate the configuration itself (which should be done with the nix language). So the *indirect* cost of such a change as proposed in this PR is not insignificant either.

At the end of the day, I'm really not sure which direction the core NixOS team and the community feel the project should continue in, but there are aspects of both arguments with merit.
