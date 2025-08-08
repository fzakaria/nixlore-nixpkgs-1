From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 08 Aug 2025 12:21:36 +0000
Message-ID: <416148.rc2262830095@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2262830095
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +          web.address = ":80";
> +          websecure = {
> +            address = ":443";
> +            transport.respondingTimeouts.readTimeout = "30m";
> +            http.tls.certResolver = "letsencrypt";
> +          };
> +        };
> +        serversTransport.insecureSkipVerify = true;

```suggestion
```
Ditto for this, which is a massive security hole and basically nullifies HTTPS. It was likely meant to be used in a very early version of Pangolin that did not yet support HTTPS.
