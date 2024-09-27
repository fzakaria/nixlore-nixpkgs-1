From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Fri, 27 Sep 2024 06:22:22 +0000
Message-ID: <344586.c2378489367@nixpkgs.nixlore.dev>
In-Reply-To: <344586@nixpkgs.nixlore.dev>
References: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586#issuecomment-2378489367
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look @drupol

I agree that my solution was not ideal for people that used custom http/https ports. I just pushed a new revision of my change and added two new options for setting the ports used by caddy. I split them up in separate commits for better traceability.

W.r.t. the option of disabling http traffic entirely: caddy by default uses the http port to forward to https (https://caddyserver.com/docs/automatic-https#effects). There also does not exist an option to disable the http port globally, one must disable automatic redirects to achieve this. So I think it should be safe to set the port globally.

However, this could be considered a breaking change: What if someone already extended the global settings of caddy with custom ports. By using types.lines, they would be merged, but I am not sure how caddy handles duplicate settings.

Therefore, I marked this PR as draft to prevent accidental merges before we have some clarity on this point.
