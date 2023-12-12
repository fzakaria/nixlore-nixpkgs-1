From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 01:21:21 +0000
Message-ID: <273068.rc1423297929@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422890724@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422890724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423297929
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -192,6 +192,8 @@ let
>        ${lib.optionalString unshareCgroup "--unshare-cgroup"}
>        ${lib.optionalString dieWithParent "--die-with-parent"}
>        --ro-bind /nix /nix
> +      --ro-bind /etc /.host-etc
> +      --tmpfs /tmp

The biggest problem I see with private tmp by default is that buildFHSEnv is mostly used for GUI user applications, many of which include a file picker. If the user navigates to `/tmp` or other "user data" directories, they expect to find the "host" system's data in it.

Remember that, eventhough it uses sandboxing to achieve its purpose, buildFHSEnv is a compatibility tool, not a sandboxing one; we want as little difference to the "host" system as possible.

In the case of Steam, we have a case of it doing stupid things it shouldn't to work around. Unless such a case exists, we should follow the principle of least surprise and not sandbox `/tmp`.  
Though even with Steam I'm hesitant. You already had to make an exception for dumps. As soon as we work around undesired behaviour using such a hammer approach, it's now our responsibility that all desired features still work.

It's a bit contrived but imagine a user creating a temporary Steam library inside `/tmp` in order to muck around with some game. If they needed to modify game files, it'd be hella confusing to not find your game library in `/tmp` and I don't even see an easy way to access it otherwise.  
Now, in this case I think it's still better to work around the known existing issue at the cost of possible confusion in edge-cases but it's not clear-cut; certainly not in general.
