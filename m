From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 00:28:43 +0000
Message-ID: <393448.rc2015170875@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015170875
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

> In the case where the tag is force-pushed, it is actually a good thing that you get served the "original" revision, and not the new one. It is the one for which the package was tested when merged in nixpkgs. This is expected.

But, you won't get served the original revision if you don't have the default substituter configured. You'll get a hash mismatch because of the impurity of tag-referenced source code. It's state, effectively.

> There are for sure several thousands of git fetches using a commit hash. We do this when it is necessary, which happens very frequently (upstream doesn't do releases/tags, need to package a specific version...). Also, 6000 is not that huge compared to the ~40k instances of fetchFromGitHub alone.

"need to package a specific version" could apply anywhere - I think that's up to the maintainer. And, yeah, pinning by tag may be how the majority have decided to reference source code - that's unfortunate IMO.

> However, when a tag is available, I confirm you that this is what should be done.

Why?

> If you find this behavior weird/unwanted/dangerous, then I would say that it wouldn't make sense to use nixpkgs at all.

Sure. Or, maybe we can start to change the paradigm/default, here. "Be the change you want to see" and all that.

> Pinning this single package would not change anything in the grand scheme of things.

Then let's merge it in :laughing:!
