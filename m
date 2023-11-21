From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: 11.5.1 -> 11.6.0
Date: Tue, 21 Nov 2023 14:42:56 +0000
Message-ID: <268785.rc1400707398@nixpkgs.nixlore.dev>
In-Reply-To: <268785.rc1400690556@nixpkgs.nixlore.dev>
References: <268785@nixpkgs.nixlore.dev> <268785.rc1400690556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268785#discussion_r1400707398
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
> @@ -7,17 +7,19 @@
> [...]
> -  packageVersion = "11.5.1";
> +  packageVersion = "11.6.0";
>    applicationName = "Floorp";
>    binaryName = "floorp";
> -  version = "155.4.0";
> +
> +  # Must match the contents of `browser/config/version.txt` in the source tree
> +  version = "155.5.0";

Well, Floorp builds from the ESR 115.x branch of Firefox, that is basically why.

But you're right, it could potentially break - I'll take a more in-depth look at what is being applied and how that (could) affect builds, before anything really does.

Thing is, completely de-coupling this from the Mozilla version line would probably mean teaching `buildMozillaMach` how to deal with custom version numbers and just make things more complicated/intricate.

Thanks for taking a look!
