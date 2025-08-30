From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Sat, 30 Aug 2025 07:18:05 +0000
Message-ID: <409797.c3239023882@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3239023882
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that nix-env dislikes when meta contains `null` values (possibly nested in deeper attributes). 

You are correct, the error message comes from here: https://github.com/NixOS/nix/blob/401e7fe3ad2d01bab628c50bb34450e29d95882b/src/nix/nix-env/nix-env.cc#L1227

It’s bad that the error was only discovered after merge since we don’t seem to use nix-env in GitHub CI. Is also a strange requirement on the `nix-env` part. I’ll post a fixed version of this later.
