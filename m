From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Sat, 25 Jan 2025 03:06:46 +0000
Message-ID: <375423.rc1929445220@nixpkgs.nixlore.dev>
In-Reply-To: <375423.rc1929443846@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev> <375423.rc1929443846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#discussion_r1929445220
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -2,13 +2,15 @@
> [...]
>  buildFHSEnv {
>    pname = "umu-launcher";
>    inherit (umu-launcher-unwrapped) version meta;
>  
> -  # Use umu-launcher-unwrapped from the package args, to simplify overriding
> -  targetPkgs = _: [ umu-launcher-unwrapped ];
> +  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ] ++ extraPkgs pkgs;
> +  multiPkgs = extraLibraries;

The key part of the suggestion isn't restoring the removed comment (although, I see no reason to remove it).

Rather, the main suggestion is to use the unwrapped package supplied in the package-args, instead of getting it from the `pkgs` parameter.

> Unsure why this comment is necessary?

No comment is ever strictly necessary, but they're often helpful :slightly_smiling_face: 

The intention was just to clarify that _not_ using `pkgs` is deliberate.

> I'm truthfully unsure how often you would need to override the unwrapped umu unless you have your own patches or something.

IDK how _often_ it'll be done. But without this change is is pretty difficult, if not effectively impossible...

One example of where it'd be useful to override the unwrapped package would be https://github.com/Open-Wine-Components/umu-launcher/pull/345/files#diff-4e74bf6538fc7de7d7b203496a73b9855650c648d427d7b71b86c22bc2520a13R30-R32

Regardless, this change was already discussed in #375588, I don't see why this PR should revert it.
