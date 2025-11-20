From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/documentation: Can building man-cache be sped up?
Date: Thu, 20 Nov 2025 19:21:29 +0000
Message-ID: <384499.c3559669601@nixpkgs.nixlore.dev>
In-Reply-To: <384499@nixpkgs.nixlore.dev>
References: <384499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384499#issuecomment-3559669601
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice during rebuilds that the command is not CPU bound (not even a single core is pegged at 100%), network bound (less than a kB/second), I/O bound (max a few MB/second, mostly a few hundred KB/second) or memory bound (35% used): https://github.com/user-attachments/assets/cb776aa0-0ecc-4113-bc5b-902c50193ba7

That is, for an extremely long time (typically 30+ minutes when updating nixpkgs), my machine seems to be doing basically nothing. Is it spending time doing `sleep` or something?
