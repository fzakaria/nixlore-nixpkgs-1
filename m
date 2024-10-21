From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: workaround idle inhibit not working in Firefox
Date: Mon, 21 Oct 2024 12:10:07 +0000
Message-ID: <348792.c2426493351@nixpkgs.nixlore.dev>
In-Reply-To: <348792@nixpkgs.nixlore.dev>
References: <348792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348792#issuecomment-2426493351
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is this like a "hack" to make Firefox always inhibit idle when playing audio/video, regardless of the application window state?

Something like `for_window [app_id="Firefox"] inhibit_idle fullscreen` already works for me to inhibit idle when watching fullscreen video, without this fix.

I think we have to be careful, to no go beyond user expectations regarding idle behavior. If Firefox is **supposed** to always inhibit idle while playing video's (or even just audio) regardless of application windows state, and this PR fixes that, then i think it's an OK change. Otherwise, we might have to create an extra option to toggle this new behavior.
