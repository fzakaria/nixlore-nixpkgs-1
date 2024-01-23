From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx.virtualHosts with forceSSL=true are open to a (minor) host-injection attack
Date: Tue, 23 Jan 2024 16:03:39 +0000
Message-ID: <277271.c1906384902@nixpkgs.nixlore.dev>
In-Reply-To: <277271@nixpkgs.nixlore.dev>
References: <277271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277271#issuecomment-1906384902
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should prob be like in HTTP -> HTTPS redirects that Certbot sets up:
> 
> ```nginx
>     if ($host = example.com) {
>         return 301 https://$host$request_uri;
>     } # managed by Certbot
> ```

That's not sufficient for server aliases, is it?
