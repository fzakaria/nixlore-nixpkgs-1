From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahaj: enable mt by default and add static
Date: Tue, 28 Nov 2023 11:46:34 +0000
Message-ID: <270608.rc1407635870@nixpkgs.nixlore.dev>
In-Reply-To: <270608.patch.ede013b98242@nixpkgs.nixlore.dev>
References: <270608@nixpkgs.nixlore.dev> <270608.patch.ede013b98242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270608#discussion_r1407635870
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blahaj/default.nix b/pkgs/tools/misc/blahaj/default.nix
> @@ -1,6 +1,9 @@
>  { lib
> +, stdenv
>  , crystal
>  , fetchFromGitHub
> +, mt ? true
> +, static ? stdenv.targetPlatform.isStatic

Is it needed to add this to all crystal packages? I think it should be done in crystal builder.
