From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui
Date: Sun, 26 Jan 2025 21:38:19 +0000
Message-ID: <337159.c2614601338@nixpkgs.nixlore.dev>
In-Reply-To: <337159@nixpkgs.nixlore.dev>
References: <337159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337159#issuecomment-2614601338
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I found a workaround and forgot to update my comment:
> 
>   services = {
>     ollama = {
>       enable = true;
>       acceleration = "rocm";
>       rocmOverrideGfx = "10.1.0"; # For gfx1010, 5700XT GPU - taken from https://github.com/ollama/ollama/issues/2503#issuecomment-2487697119
>     };
>     open-webui = {
>       enable = true;
>       port = 11111;
>       environment = {
>         WEBUI_AUTH = "False";
>       };
>     };
>   };
> 
> make sure to REMOVE the rocmSupport line

Do you mean `nixpkgs.config.rocmSupport`?
