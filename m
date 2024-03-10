From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 10 Mar 2024 22:56:38 +0000
Message-ID: <289593.rc1519001522@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1500189510@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1500189510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1519001522
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -80,6 +86,77 @@ import ./make-test-python.nix {
> [...]
> +          /run
> +          /run/systemd
> +          /run/systemd/incoming
> +          /sys
> +          /tmp
> +          /usr
> +          /var
> +          /var/tmp

I'm not fond of requiring users to explicitly pull in confinement.dynamicUser; my interest in this PR lies in that existing services become much easier to use as is now so adding more knobs somewhat murks the point. I agree an assertion + separate option makes the dynamicuser option stand out more and will lead to less unexpected behaviors, but I expect confinement to give no writable directory more than I expect a /tmp to be available, so I think I would just find this annoying in practice.

As for the default of PrivateTmp "becoming" false I don't think that's much of a problem -- at very least:
- this won't break anything, because this only impacts services with dynamicuser enabled (I haven't found any other setting that implies it), and it's not possible to use it now, so no use case is broken
- when enabling it the user will test the service and I think it'll be obvious that /tmp is missing from any error that pops up (I don't consider confinement to be something that can be enabled and trusted to work without testing); and I find the documentation julm added to be sufficient in understanding what happened (but then again, I was here in this PR, so not in a position to judge how surprising that really is)

So I'm in favor of the current solution, but we can keep discussing if you really prefer having a separate option.
