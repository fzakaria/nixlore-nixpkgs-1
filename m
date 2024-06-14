From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 20:15:23 +0000
Message-ID: <311811.rc1640310886@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632397470@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632397470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640310886
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -176,6 +178,18 @@ stdenv.mkDerivation rec {
>      rm -r "$out/share"
>    '';
>  
> +  passthru = {} // optionalAttrs (singleBinary != false) {
> +    # everything in the single binary gets the same verdict, so we
> +    # override _that case_ with verdicts from separate binaries.
> +    #
> +    # binlore only spots exec in runcon on some platforms (i.e., not

Am I reading you right that the question is why I didn't override the runcon verdict for split binaries?

Fair. I was kinda punting on it here. The command help makes it clear that it is for running other commands, so I'm assuming the macOS version of it is just ~neutered and therefore safe-ish to go ahead and resolve cleanly on macOS.

That said, you've made me think a little harder about it and there's also a case that it's unnecessarily annoying to let people PR something that resholve doesn't object to on the split binary on macOS that then breaks in ofBorg from linux.

I'll chew on it, but I'm leaning towards hard-setting runcon to "can" for both platforms in my next push. If it actually disrupts some legitimate use of the command on macOS, someone will likely show up to question it at that point.
