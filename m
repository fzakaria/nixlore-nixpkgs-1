From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 22:26:47 +0000
Message-ID: <275484.c1863558456@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1863558456
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So having an add_header statement in a location block means all the add_header statements from the parent block get ignored? Ouch. Yeah that makes sense then.

Yes, nginx ignores them.
Example configuration:
```
  server {
    ...
    location / {
      try_files $uri =404;
    }
    location ^~ /images/ {
      try_files $uri =404;
      alias /var/data/gitea/data/avatars/;
      default_type "image";
      add_header Cache-Control 'public, max-age=2419200, must-revalidate';
    }
    add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';
    add_header Alt-Svc 'h3=":$server_port"; ma=86400';
  }
```
If request the file `/index.html`, the server will return the following headers - `Strict-Transport-Security` and `Alt-Svc`
But when requesting the file `/images/example.gif` only `Cache-Control`.
