From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: filter more options when listening has quic
Date: Sun, 10 Dec 2023 19:37:54 +0000
Message-ID: <270270.c1849061175@nixpkgs.nixlore.dev>
In-Reply-To: <270270@nixpkgs.nixlore.dev>
References: <270270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270270#issuecomment-1849061175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give a minimal test example to check?

Basically my server blocks start like this:

```
        server {
                listen 0.0.0.0:443 quic default_server reuseport ;
                listen 0.0.0.0:443 ssl default_server reuseport backlog=1024 deferred fastopen=256;
                listen [::]:443 quic default_server reuseport ;
                listen [::]:443 ssl default_server reuseport backlog=1024 deferred fastopen=256;
```

Without this patch the quic line would also have backlog and deferred which doesn't work and breaks nginx from properly working.

I have those options because of https://github.com/SuperSandro2000/nixos-modules/blob/master/modules/nginx.nix#L130-L156

I don't plan to contact upstream about this since this is a problem in our templating.
