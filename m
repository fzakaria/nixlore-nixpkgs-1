From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 17 Nov 2025 18:25:14 +0000
Message-ID: <412668.rc2535111509@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2167349924@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2167349924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2535111509
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +              };
> +            };
> +            endpoints = {
> +              custom = [
> +                {
> +                  name = "OpenRouter";
> +                  # Note that the following $ should be escaped with a backslash, not '''
> +                  apiKey = "''${OPENROUTER_KEY}";

Oops, I forgot this whole expression was in a multiline string (partially because I'm not used to inline syntax highlighting with the `# nix` comment :D)

But rendering the doc the extra `''`s are still there but not in regular multiline strings. I'll try using an attrset for the `example` rather than a multiline string, IIUC the only downside is that it gets rid of comments.
