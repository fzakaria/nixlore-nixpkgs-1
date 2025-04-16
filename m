From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Wed, 16 Apr 2025 21:46:14 +0000
Message-ID: <369915.rc2047814146@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2047814146
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ] ++ lib.optional gamemodeSupport gamemode.dev;
> +
> +  hardeningEnable = lib.optionals stdenv.hostPlatform.isLinux [ "pie" ];
> +
> +  cmakeFlags =
> +    [
> +      (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
> +      (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" (lib.versions.major kdePackages.qtbase.version))

> In the final decision of the steering committee:
> 
> > [...]
> 
> I can find no reference of this in the Code of Conduct to DRM circumvention being disallowed as it primarily focuses on interpersonal behavior in the community (which I hope and believe I have followed the standards set forth in).

I never meant to imply that this in violation of the Code of Conduct. Like you said, the CoC primarily focuses on interpersonal behavior; this is a technical and legal issue

> We, the Nix Steering Committee, believe that Nixpkgs can accept the contribution of a PolyMC package, so long as whoever maintains that package abides by our Code of Conduct and values and there are no other reasons for rejection.

I don't believe this statement is very relevant to this topic in the first place, though. Much of the original thread, and this entire response is more-so focused on the behavior of upstream, differentiating contributors like yourself from them, and possible security concerns. In fact, the only mention (I can find) of this flag allowing you to essentially pirate the game is [here](https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2552199580), and it was only really acknowledged by an upstream developer [here](https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2552206483)

> [The team] believe[s] in user freedom, it makes no sense to impose an arbitrary DRM restriction (which generally hurt legitimate users more than anyone else) in a libre software project. The only reason it's even kept as a compile time option is in order to comply with some distribution platforms potentially requiring it to be set.

And as much as we should appreciate user freedom, it's important to note how implementing (or removing) features like this can impact the project at large. The distributions that require this flag to be set usually do so in order to protect themselves from potential legal trouble, which could very well endanger them and undermine that same goal of user freedom

-----

So to hopefully clear things up, I want to ask @NixOS/steering:

- What is the committee's stance on packages that may **directly violate agreements with third parties**?
  - i.e., terms of service, end user license agreements
  - Packages with specific code to bypass, workaround, or otherwise ignore said agreements
- What is the committee's stance on packages that may **directly enable piracy**?
  - Specifically, packages with code meant to work around protections. Not packages that could be use indirectly like a (de)compiler, torrent client, or web browser
  - Examples may include direct game "cracks", specific client modifications, etc.
- Should we alert users of these possibilities?
  - Some packages (like this) may cause users to unknowingly violate agreements with third party vendors or even enter legal grey areas
  - This is very inconsistent currently, with some examples being:
    - The [Minecraft NixOS module](https://github.com/NixOS/nixpkgs/blob/d2f6f28bc5c823e1817d68769f3c8e389b0b41f0/nixos/modules/services/games/minecraft-server.nix#L318-L324) requiring users to agree to the EULA
    - [Bluemap](https://github.com/NixOS/nixpkgs/blob/d2f6f28bc5c823e1817d68769f3c8e389b0b41f0/nixos/modules/services/web-apps/bluemap.nix#L309-L315) doing the same thing
    - yt-dlp being packaged with no warning, as mentioned above
    - Some packages (like [`corefonts`](https://github.com/NixOS/nixpkgs/blob/d2f6f28bc5c823e1817d68769f3c8e389b0b41f0/pkgs/by-name/co/corefonts/package.nix#L127-L128)) installing the EULA, but not giving any notice or ensuring it's been agreed to
- How should these packages be handled in regards to foundation resources like the hydra.nixos.org cache?
  - Obligatory IANAL, but AFAIK the Foundation could face legal trouble for hosting binaries for some packages through laws like the DMCA
  - Unfree packages are restricted from building for similar reasons
  - Copyright-related actions taken against open source hosters seem to be getting more common, with Nintendo's DMCA notices to GitHub being a recent example
  
Thanks in advance :)
