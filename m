From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: handle some arguments correctly for genericBuild and melpaBuild
Date: Sat, 20 Jul 2024 02:29:32 +0000
Message-ID: <328453.rc1685216062@nixpkgs.nixlore.dev>
In-Reply-To: <328453.patch.54d71f7a9c5d@nixpkgs.nixlore.dev>
References: <328453@nixpkgs.nixlore.dev> <328453.patch.54d71f7a9c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328453#discussion_r1685216062
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -51,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: ({
>  
>    buildInputs = [emacs texinfo] ++ packageRequires ++ buildInputs;
>    propagatedBuildInputs = packageRequires;

For elisp package builders (genericBuild, trivialBuild, elpaBuild, melpaBuild), all attributes can only be in one of two states:
- they are overridden by user-specified ones
- or they are merged with user-specified ones.

I think presumably some attributes should be classified into the second class.  So I change those attributes in this PR and leave others untouched.

I do not think there is a principled way to classify them though.  Any thoughts from people who are familiar with builders in other ecosystems?
