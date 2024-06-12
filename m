From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Wed, 12 Jun 2024 08:19:41 +0000
Message-ID: <318647.c2162396259@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2162396259
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing you're running into a dependency issue. We don't directly reference `Microsoft.Extensions.DependencyInjection`. Instead we reference both `Microsoft.Extensions.DependencyInjection.Abstraction` and `Microsoft.Extensions.Hosting`. As such, `Microsoft.Extensions.DependencyInjection` is a transient dependency, and with enough version fuckery, this might be the problem.
