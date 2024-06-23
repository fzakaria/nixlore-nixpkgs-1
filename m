From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Sun, 23 Jun 2024 09:19:05 +0000
Message-ID: <304918.rc1650026603@nixpkgs.nixlore.dev>
In-Reply-To: <304918.rc1571140479@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev> <304918.rc1571140479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#discussion_r1650026603
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cope/default.nix b/pkgs/tools/misc/cope/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  buildInputs = with perlPackages; [ EnvPath FileShareDir IOPty IOStty ListMoreUtils RegexpCommon RegexpIPv6 ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    mv $out/lib/perl5/site_perl/${perl.version}/auto/share/dist/Cope/* $out/bin/
> +    rm -r $out/lib/perl5/site_perl/${perl.version}/auto

To be honest, I'm not sure...  I didn't author this the nix package metadata initially, so it's quite old  (almost all the things you've pointed out have evloved from what was acceptable in the days when it was originally added to NixPkgs).  

I tried to PR the fix to point at my fork of cope in Dec, but it wasn't accepted and cope was removed...  Anyway I get that if I want to re-add it I'll have to bring it up to current nix-pkg standards.  It'll be a slow process for me, since I'm still relatively new to Nix, I do welcome you're input/feedback.   I'll pick this up again when I'm back from travelling and around my main nix desktop again.
