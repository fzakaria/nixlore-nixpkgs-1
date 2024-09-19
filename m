From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: error loading secret permission denied
Date: Thu, 19 Sep 2024 12:02:26 +0000
Message-ID: <325374.c2360801875@nixpkgs.nixlore.dev>
In-Reply-To: <325374@nixpkgs.nixlore.dev>
References: <325374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325374#issuecomment-2360801875
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response. This slipped through my notifications.

---

I am personally against bootstrap scripts where root is used to copy files to make them available to the service user. Security vs Convenience is always a tradeoff.

You are more than welcome to add a bootstrap script to your personal config via `ExecStartPre` if that better suits your personal needs

i.e. `systemd.services."authelia-${instanceNameHere}".serviceConfig.ExecStartPre = yourScript`
(I can expand this with a full example if necessary :slightly_smiling_face:)

Or you can adjust the permissions on the secret to accurately match the access you'd like it to have rather than duplicating it. But as I said it's your computer, you get to pick the setup that fits you best, but especially for authelia being a security sensitive program I lean towards less convenience and more accurate/granular permissioning for access as the default.
There should be no blockers inherent to how the module is written/configured which would prevent you from approaching this your own way via the config path I listed above.

Some documentation may be in order to explain "if you want an authelia instance to have access to the secret files you use you'll want to consider x y z" but for actually setting the permissions it's implementation specific (i.e. manually managing files, age, sops, etc) and a lot of this would apply to numerous other nixos services and general linux & systemd usage.
