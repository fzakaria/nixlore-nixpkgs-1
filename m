From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap-exporter: Set persistent user
Date: Tue, 09 Jul 2024 11:40:33 +0000
Message-ID: <325796.c2217424235@nixpkgs.nixlore.dev>
In-Reply-To: <325796@nixpkgs.nixlore.dev>
References: <325796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325796#issuecomment-2217424235
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehh, you're right, apologies!

> SupplementaryGroups would also be an option, but you would have to also conjure a group and refer to a systemd.service whose name is an implementation detail.

I still disagree though:

* it's always prometheus-*-exporter in this case.
* the module-system is here for a reason: if you need to modify a systemd unit for your own needs, you're free to do so. Or in other words, backporting a systemd unit rename to a stable NixOS would be a breaking change.
* every single instance of DynamicUser would have the same issue as here, in fact DynamicUser is preferred where possible: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
* finally, you're already relying on the unit name in your current solution.
