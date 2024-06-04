From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Tue, 04 Jun 2024 08:36:24 +0000
Message-ID: <286124.rc1625601189@nixpkgs.nixlore.dev>
In-Reply-To: <286124.rc1485110899@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev> <286124.rc1485110899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#discussion_r1625601189
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
> @@ -1,14 +1,20 @@
> [...]
> -    owner = "martanne";
> -    repo = "abduco";
> -    rev = "8c32909a159aaa9484c82b71f05b7a73321eb491";
> -    sha256 = "0a3p8xljhpk7zh203s75248blfir15smgw5jmszwbmdpy4mqzd53";
> +  src = fetchzip {
> +    urls = [
> +      "https://github.com/${owner}/${name}/archive/${rev}.tar.gz"
> +      "https://git.sr.ht/~${owner}/${name}/archive/${rev}.tar.gz"

What do you think happens more… mirrors going down or a Git _and_ NAR hash conflict that would cause wrong code to be shipped? I’ll spoil it & tell you that it will be servers going down. These projects explicitly state that they are using mirrors & shipping the same code to the multiple repos for accessibility & resilience. Microsoft GitHub goes down or times out several times a month in my region of the world (& it’s _very_ annoying). I would not just honoring the maker’s mirror remark but also encouraging others to make sure their code isn’t centralized in one spot for when the server is down, the net is down, or a new sanction is raised.
