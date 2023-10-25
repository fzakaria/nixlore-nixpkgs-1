From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Wed, 25 Oct 2023 10:28:27 +0000
Message-ID: <262915.rc1371514015@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1371341015@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1371341015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1371514015
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,149 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.hooks != [ ] || cfg.emailRecipients != [ ]
> +          || builtins.any (x: builtins.elem x cfg.extraFlags) [ "-stdout" "-email" "-watchlist" ];
> +        message = "You must specify at least one hook or email recipient for Cert Spotter";
> +      }
> +      {
> +        assertion = (cfg.emailRecipients != [ ]) -> (cfg.sendmailPath != "/run/current-system/sw/bin/false");

I don't understand why specifying `-watchlist` via extraFlags satisfies this assertion.

I would prefer if you didn't try parsing extraFlags, because the Golang flag parsing is [not _that_ straighforward](https://pkg.go.dev/flag#hdr-Command_line_flag_syntax). Frankly, I think it's better to keep the old assertion and get rid of it entirely if and when I convince certspotter people that running without notification methods should be fine (which btw they don't actually check for correctly, because running with an empty email file will satisfy [that check](https://github.com/SSLMate/certspotter/blob/master/cmd/certspotter/main.go#L218C31-L218C47)).

Note also that overriding assertions in modules you use is extremely annoying (they go into a list, as opposed to a dict, so one can't just override them by name), so one should use them only for cases where not only we can't think of a reason to use the module in a way that violates the proposed assertion, but where we can convince ourselves under some reasonable standard of proof that it's ~impossible _and_ where they serve a purpose (e.g. preventing a hard-to-notice misconfiguration, or preventing us from building a system image that will not boot). In this case the misconfiguration will be immediately obvious (the service fails to start with an explanatory message) and will not brick the machine.

E: Actually, we will never fail to satisfy that check, because we provide [a hook directory](https://github.com/SSLMate/certspotter/blob/f38583b79f05e196462861a9e8cadfad1c414c33/cmd/certspotter/main.go#L218C75-L218C103).
