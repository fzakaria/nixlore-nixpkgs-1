From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 6.3.1 -> 6.4.0
Date: Mon, 11 Nov 2024 17:02:01 +0000
Message-ID: <355199.c2468644533@nixpkgs.nixlore.dev>
In-Reply-To: <355199@nixpkgs.nixlore.dev>
References: <355199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355199#issuecomment-2468644533
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't merge this yet, the nixos module is broken in regard to version updates. Currently, we just copy the new version on top of the old version and pray that everything still works. This doesn't handle files that where removed in a newer version, in the update from 6.2.0 to 6.3.1 the `lib/monitoring_helper/health_checker/unprocessable_mail.rb` was removed. As we only add files and never remove them this cause the application to still load this check and fail with an error message when trying to open this Monitoring section of the admin interface.
