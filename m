From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Wed, 12 Jun 2024 20:55:58 +0000
Message-ID: <318647.c2163885583@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2163885583
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing you're running into a dependency issue. We don't directly reference `Microsoft.Extensions.DependencyInjection`. Instead we reference both `Microsoft.Extensions.DependencyInjection.Abstraction` and `Microsoft.Extensions.Hosting`. As such, `Microsoft.Extensions.DependencyInjection` is a transient dependency, and with enough version fuckery, this might be the problem.

It does look like [`Microsoft.Extensions.DependencyInjection` is explicitly included in our dependency list](https://github.com/l0b0/nixpkgs/blob/nexusmods-app-update/pkgs/by-name/ne/nexusmods-app/deps.nix#L226), though.
