From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 00:14:35 +0000
Message-ID: <393448.rc2015162032@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015162032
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

> While you are definitely correct @johnrichardrinehart, tag-fetching is the default/go-to way of fetching sources from GitHub in nixpkgs. While it has the drawback you mention, it allows for bumping versions automatically with the bot.
I genuinely don't know if this kind of choice is subjective enough to fall under the authority of the package maintainer or not. If it does, then do whatever you feel like.

Thanks for mentioning the bot (I guess you mean `ryantm`'s bot?). It's a good idea. But, there are >6000 `git` revisions pinned in `nixos/nixpkgs`, now, [1] so I feel I'm in good company/safe territory, here, and I'm happy to bump the revision when a release comes out or transfer ownership to another maintainer if I'm lacking and let them tag-pin.

> The rationale is that if many maintainers start making things differently from the adopted conventions, for "personal" preferences, then the giant code base that is nixpkgs will get harder to maintain.

Sure, if there's a hard constraint  to use tags which will otherwise block the merge, then okay.... But, I feel like maintainers should have at least this freedom.

> As maintainers statistically come and go, following conventions and ensuring the maximum homogeneity in the code has great value.

Sure, but the convention is to pin the source code, AFAICT, not to only pin by tag. Otherwise, I guess we should change the other 6000+ revisions to tags (even if tags don't exist?).

[1] - 
```bash
$ pwd; git rev-parse HEAD; rg 'rev = \"[0-9a-zA-Z]{40}\"'  | wc -l                                                
/home/john/code/repos/others/nixos/nixpkgs
b3bc5d008ba5139cd6f69a489080b11691a72ef0
6130
```
