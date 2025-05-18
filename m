From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.16.0-rc.1 -> 0.16.0-dev.2
Date: Sun, 18 May 2025 02:06:18 +0000
Message-ID: <408163.c2888708349@nixpkgs.nixlore.dev>
In-Reply-To: <408163@nixpkgs.nixlore.dev>
References: <408163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408163#issuecomment-2888708349
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt Found the problem. nix-update only updates to versions it considers stable by default. For this it uses a [regex](https://github.com/Mic92/nix-update/blob/1.11.0/nix_update/version/__init__.py#L83) which matches the `rc` version but not the `dev` versions, so the unstable update script would only update to `dev` versions because it (incorrectly) considers those stable but not to `rc` versions. Fixed this in #408220
