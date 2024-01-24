From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx.virtualHosts with forceSSL=true are open to a (minor) host-injection attack
Date: Wed, 24 Jan 2024 12:35:52 +0000
Message-ID: <277271.c1908041128@nixpkgs.nixlore.dev>
In-Reply-To: <277271@nixpkgs.nixlore.dev>
References: <277271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277271#issuecomment-1908041128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can mitigate this by having a default server named ``_`` in place which just uses addSsl and not forceSsl. I am not sure what cert we should use it for it, maybe a self signed would be a good option, as it most likely will be always not matching with the hostname anyway.
