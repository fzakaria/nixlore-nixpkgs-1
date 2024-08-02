From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Fri, 02 Aug 2024 10:45:09 +0000
Message-ID: <331465.rc1701680911@nixpkgs.nixlore.dev>
In-Reply-To: <331465.rc1700547124@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.rc1700547124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1701680911
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -165,29 +175,66 @@ in
>        message = "Exactly one of services.cgit.${vhost}.scanPath or services.cgit.${vhost}.repos must be set.";
>      }) cfgs;
> 
> -    services.fcgiwrap.enable = true;
> +    warnings = flatten (flip mapAttrsToList cfgs (inst: cfg:
> +      optional (cfg.user == "root") ''
> +        `services.cgit.${inst}` is configured to run as root.
> +        This has security implications: <TODO: advisory link>.

- giving advice != breaking updates
- correctly handling != breaking the (already very weak) promise that's associated with stable
- also: correctly handling != hyperfocussing on a single thing, to the detriment of everything else
- letting someone know != breaking their toys (except if your business is a criminal enterprise)
  - corollary: breaking someone's livelihood in order to "let them know" is very much considered harrassment in society and rightfully so

Also: Breaking updates for security reasons introduces much greater security hazards - as already detailed by various people: somebody not reading warnings might also just ignore broken autoUpdates, destroying our ability to protect those users from much higher-severity issues

> I think you have made your position very clear by now, however.

Low blow! This is not about my position! Or yours.

---

I think if we focus on solutions that minimize breakage, we might actually stumble upon some very interesting possibilities:

- introduce flags for levels of exposure, indicating how much "breakage for security" you're expecting / willing to tolerate
  - that could range from: `public_multiuser_system_preventively_boot_into_rescue_mode_on_slightest_danger` to `sir_this_is_a_livingroom_raspi`
- Change the default fcgiwrap user, if we must:
  - It won't block other security updates
  - Many cgi services won't care about running as any particular user
  - Users trying to find out why their stuff broke will see the eval warning
