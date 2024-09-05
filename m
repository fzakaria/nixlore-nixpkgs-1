From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Thu, 05 Sep 2024 16:14:23 +0000
Message-ID: <336983.rc1745829421@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1744598052@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1744598052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1745829421
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
> @@ -0,0 +1,65 @@
> [...]
> +      # dm-verity needs additional udev rules from LVM to work.
> +      services.lvm.enable = true;
> +
> +      # The additional targets and store paths allow users to integrate verity-protected devices
> +      # through the systemd tooling.
> +      systemd = {
> +        additionalUpstreamUnits = [
> +          # https://github.com/systemd/systemd/blob/main/units/veritysetup-pre.target

I think that's my doing, or at least my accidental prompting. When I review, I leave comments where I try to find out what the various constituent parts that are referenced land. Being able to show the research done -- as it were, notes on the margin of the page -- is a critical part of how I review that something is fit for purpose. 

* What does this service/tool do? 
* Where are its docs? 
* What other things can it do, other than what this particular PR lights up?

By commenting on the PR and linking the material, I hope to bring it into the conversation, so that others reviewing it might also bring new answers and new questions prompted by the source material.

I **don't** mean by commenting in the view that these URLs and reference material need to land in the source. Having them be clickable in the PR review is enough of a breadcrumb to follow, in my view. 

Though, unlike the view you express above, I don't find them particularly irksome.
