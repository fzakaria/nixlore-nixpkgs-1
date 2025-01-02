From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Thu, 02 Jan 2025 22:36:49 +0000
Message-ID: <370076.c2568466328@nixpkgs.nixlore.dev>
In-Reply-To: <370076@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#issuecomment-2568466328
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied that refactor.

While checking the meson.build i did not find any evidence that resolved actually requires gcrypt ( https://github.com/systemd/systemd/blob/89c4fe6c211d5e9cb380329f638609dec26bed0a/meson.build#L3110 ), tho i have removed that.

(edit: The meson file also states kinda that both gcrypt and openssl are supported, tho gcrypt is preferred when available https://github.com/systemd/systemd/blob/89c4fe6c211d5e9cb380329f638609dec26bed0a/meson.build#L1537 )

Importd supports both openssl or gcrypt according the meson.build  ( https://github.com/systemd/systemd/blob/89c4fe6c211d5e9cb380329f638609dec26bed0a/meson.build#L1639 )

So i switched the gcrypt to a withGcrypt to comply with the other options.
