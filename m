From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Sun, 09 Jun 2024 21:57:35 +0000
Message-ID: <318101.rc1632399903@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1632135298@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1632135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1632399903
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +        --set-key="Keywords" --set-value="git;" \
> +        --set-key="StartupWMClass" --set-value="GitButler" \
> +        $out/share/applications/git-butler.desktop
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';
> +

> you should be upgrading to either the feature, production, or beta branch (545, 550, and 555 respectively) of the driver. i have a 1660 super on 550 (which config.boot.kernelPackages.nvidiaPackages.latest currently refers to) and this works as expected

I can't, the latest versions have problems with my card, plus am not sure that this problem has anything to do with the GPU driver version 

> but i don't think it should be expected for nixpkgs maintainers to keep up with all of these possible issues and adopt the workarounds (that may or may not affect most users and could give an unexpected experience) into their packages. in this case specifically, it seems like it doesn't affect many people, requires a drastic action of disabling composting entirely, can be fixed with one environment variable, and may only be the result of an outdated driver. i don't think this is a fair tradeoff

fair enough, I just saw a number of the packages do handle this case so I thought that it doesn't add cost (in terms of maintenance) but yeah, it's not our job to deal with these issues

> i think a better solution for this case (and others) would be to help make users aware and avoid endless searching by making an issue. as 535 is actually still available in nixpkgs (i didn't know this until i started writing this part lol) and this may affect all webkitgtk apps, this should probably have it's own dedicated thread that will be easier to find, provide these workarounds, and notify maintainers so they can look into possible fixes as well

am not sure if this issue is only presented with 535 yet, but I think it's a good idea to start a specific thread for it may be on the form so search engines can index it easily
