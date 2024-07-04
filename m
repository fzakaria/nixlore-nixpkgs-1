From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Thu, 04 Jul 2024 07:30:35 +0000
Message-ID: <324471.rc1665262139@nixpkgs.nixlore.dev>
In-Reply-To: <324471.rc1665225204@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev> <324471.rc1665225204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#discussion_r1665262139
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/clang-4.8.patch b/pkgs/development/libraries/db/clang-4.8.patch
> @@ -183,7 +203,7 @@ diff -ur a/dist/aclocal/sequence.m4 b/dist/aclocal/sequence.m4
>   			$db_cv_seq_type l;
>   			unsigned $db_cv_seq_type u;
>  @@ -59,7 +62,9 @@
> -				return (1);

so i added a space to un-corrupt the diff. i guess generating a diff the first character is a space, + or -, except this line was missing the space and `git apply` was complaining about the patch being corrupted so i fixed it. i can revert it as patch doesn't seem to care and doesn't effect the derivation either way.
