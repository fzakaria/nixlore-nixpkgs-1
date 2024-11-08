From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Fri, 08 Nov 2024 16:33:24 +0000
Message-ID: <353386.rc1834699010@nixpkgs.nixlore.dev>
In-Reply-To: <353386.rc1829557958@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.rc1829557958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1834699010
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  python3,
> +}:
> +let
> +  py-pkgs = python.pkgs;
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      # Current nixpkgs version is too outdated, posting maintainer
> +      # explicitly warns against relaxing this dependency

Thanks for reviewing. The pyproject.toml of posting contains this fragment:
```
"textual[syntax]==0.85.0",
# pinned intentionally
```
I assume this means that older versions of textual will cause bugs. Though I suppose you're right in that nothing is stopping me from updating it. I'll see if I can get that working and update the PR today or tomorrow.

EDIT: Textual is now bumped in this PR :+1:
