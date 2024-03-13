From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix artifact builds by removing extraneous env-vars
Date: Wed, 13 Mar 2024 09:18:48 +0000
Message-ID: <295531.c1993895081@nixpkgs.nixlore.dev>
In-Reply-To: <295531@nixpkgs.nixlore.dev>
References: <295531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295531#issuecomment-1993895081
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is with sourceRoot = "." and cp -r . $out in installPhase. We shall either extract src into a subdirectory

Ah, thanks for the tip. It seems to be fixed now using a `preUnpack` hook.
