From: "Quince-Pie" <Quince-Pie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: Fix wayland support
Date: Thu, 26 Jun 2025 03:48:19 +0000
Message-ID: <419973.c3006946443@nixpkgs.nixlore.dev>
In-Reply-To: <419973@nixpkgs.nixlore.dev>
References: <419973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419973#issuecomment-3006946443
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages' = if python3Packages.shiboken2.meta.broken or false then python312Packages else python3Packages;`
seems to cause it to build properly. 

if `lib.meta.availableOn` doesn't respect meta.broken, can this instead just use python312Packages?
