From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 17:11:37 +0000
Message-ID: <414776.c2952771265@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952771265
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![Image](https://github.com/user-attachments/assets/69b84b26-8c53-4727-ad2f-c55d9aa6893b)

Yes, I have that set for the event domain. DNS is fine and I can reach pretalx both under its main address from `site.url` and under the "Custom domain" set in the web interface. My reverse proxy accepts both domains, adds the correct headers and stuffs everything through an SSH reverse port forwarding to the service VM running behind a dynamic IP.

Overwriting parts of your nginx config, everything seems to work.

Right now I don't want to switch to a full VPN as I really like my current approach and it works well for many other services I use. (it is very selective in what I expose)

But it seems like you brought up the actual problem. Pretalx does not want to support unencrypted connections. That means that your config is broken by design. Should your config only be used via an other proxy? Then you should come up with a solution similar to my workaround. Or do you want your nginx to work standalone? Then you would need to support HTTPS.

For my usecase I woudn't want to bother creating certificates for internal connections that are already securely encrypted.
