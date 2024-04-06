From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 09:40:54 +0000
Message-ID: <301010.rc1554557622@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1554479651@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1554479651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554557622
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  projectFile = [ "smtp4dev.sln" ];
> +  nugetDeps = ./deps.nix;
> +
> +  executables = [ "Rnwood.Smtp4dev" ];
> +
> +  patchPhase = ''
> +    substituteInPlace Rnwood.Smtp4dev/Rnwood.Smtp4dev.csproj  --replace '$(SkipClientApp)' 'true'

In my case I decided to just make the two "Projects", webgui and server separated in the build process. I don't know which one is better, Instead of using the: **envar**? SkipClientApp I replaced it so it doesn't build the webgui on the same step.

I don't know which of the two is preferable, I usually like to separate concerns.


I see that you patchelf the binary, is that necessary, should we include that here?

Feel free to add more to the commit, will add you as coauthor.
