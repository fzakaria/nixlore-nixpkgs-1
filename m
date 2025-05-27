From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: use DynamicUser again, configure bind mount
Date: Tue, 27 May 2025 20:28:42 +0000
Message-ID: <410531.c2913951393@nixpkgs.nixlore.dev>
In-Reply-To: <410531@nixpkgs.nixlore.dev>
References: <410531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410531#issuecomment-2913951393
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it made sense to have system user for prowlarr (similar to other *arr apps). This way it could be configured to use local Postrgres DB instead of sqlite using `settings`
```
      settings = {
        postgres = {
          host = "/run/postgresql";
        };
      };
```

I know that this is not something that is supported out of the box by NixOS module and can be done by hand (by creating user and modifying systemd service confing) but running service using system user helps and makes configuration consistent with other *arr apps.
