From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Sat, 03 Aug 2024 16:41:51 +0000
Message-ID: <331465.rc1702834960@nixpkgs.nixlore.dev>
In-Reply-To: <331465.rc1700547124@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.rc1700547124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1702834960
X-GitHub-Login: pacien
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

I produced the current backport with some continuity of service in mind;
My intent is to give stable users a heads-up and a way to migrate to the new
implementation on their own time before the next release, on which the
inherently insecure options are removed and cause a hard evaluation error.

I believe that system administrators are the only ones who can determine
whether a particular issue is critical and urgent for their specific system and
context. Migration work and breakage is already expected when upgrading between
stable releases, but should remain exceptional within the same stable release.

If we're instead going with a hard evaluation failure on stable as well,
similarly to what's done with packages, I think we would also need the
equivalent `nixpkgs.config.permittedInsecurePackages` to allow a temporary
bypass, allowing administrators to take responsibility on accepting the issue.
I'm not aware of an existing way to mark modules and options as vulnerable;
So, we would need a way to differentiate previously implied insecure values
from explicitly insecure ones set by users. However, I think that adding more
cases at each module's level is tricky and would lead to more confusion.

Nevertheless, I think the notification issue boils down to people (like myself)
not being aware of the existence of the security advisory list (on Discourse)
and not being subscribed to it. With an advisory there, plus a warning during
evaluation, I think we are already trying hard enough to reach users. The word
might also spread the more advisories are posted on that list too.

---

Specific notes regarding various other points having been discussed here:

Making specific services fail at runtime, to allow other parts of the system to
keep running and receive updates, might be counter-productive: deployment tools
might detect service failures and do an automatic roll-back. I expect admins to
do that manually as well. This would be kind of equivalent to an evaluation
failure, but with extra steps.

GitHub has a security advisory tab, which is still unused. However, adding yet
another channel in addition to the official Discourse category might not be
desirable. There should be only one place for this, and I'd rather have it
somewhat independant of a platform).
