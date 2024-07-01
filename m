From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addOpenGLRunpath: deprecate
Date: Mon, 01 Jul 2024 01:08:49 +0000
Message-ID: <275241.rc1660352504@nixpkgs.nixlore.dev>
In-Reply-To: <275241.rc1660305550@nixpkgs.nixlore.dev>
References: <275241@nixpkgs.nixlore.dev> <275241.rc1660305550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275241#discussion_r1660352504
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -69,6 +69,8 @@ mapAliases ({
>    adtool = throw "'adtool' has been removed, as it was broken and unmaintained";
>    adom = throw "'adom' has been removed, as it was broken and unmaintained"; # added 2024-05-09
>    advcpmv = throw "'advcpmv' has been removed, as it is not being actively maintained and break recent coreutils."; # Added 2024-03-29
> +  # Post 24.11 branch-off, this should throw an error
> +  addOpenGLRunpath = addDriverRunpath; # Added 2024-05-25

Actually. I'm pretty sure `warn`s in `aliases.nix` are allowed. Ofborg should only complain if there's a derivation left that actually asks for `addOpenGLRunpath` instead of `addDriverRunpath`
