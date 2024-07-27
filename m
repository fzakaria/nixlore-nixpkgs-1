From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwsm: 0.17.0 -> 0.17.2, fix paths and deps by wrapping the binaries
Date: Sat, 27 Jul 2024 06:13:01 +0000
Message-ID: <330245.c2253813057@nixpkgs.nixlore.dev>
In-Reply-To: <330245@nixpkgs.nixlore.dev>
References: <330245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330245#issuecomment-2253813057
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The TL;DR is: I would like to avoid _injecting_ the different Wayland packages into `uwsm` wrapper. Apart from the additional derivations (for each activated compositor one), the big issue is that it might point to the _wrong_ package. If you have a look at the `wayfire` or `sway` module, you will see that the actual package isn't `pkgs.sway` but rather a package with custom overlays applied to it

I have thought about this before and I was thinking of using `config.programs.hyprland.package` (as people like to override the options, like using from a flake) as the inputs but as you pointed out that is not enough and might still point to "different" package.

> as it was done in #320737. Ahhh. But I see that you are working on an alternative solution in #322000, nice!

#322000 does not apply on wayland sessions at all. It only affects xsession wrapper that NixOS uses. I am not working on it anymore, if anyone wants to pick that up, they have my approval.

---

My setup in https://github.com/JohnRTitor/nix-conf/tree/d7ddbdc3753369d8ec69587ae2de4f5d04ded899/modules-overlays/uwsm (based on your work), works for me as of now (for those who have been following the discussion so far). But obviously this is not ready yet to be upstreamed to nixpkgs.

I will wait for you to make the PR.
