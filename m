From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Sat, 04 Apr 2026 10:27:55 +0000
Message-ID: <349198.c4186903590@nixpkgs.nixlore.dev>
In-Reply-To: <349198@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#issuecomment-4186903590
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am interested in completing the work here. A separate PR might come later.

For the configs, I am thinking about something like:

- Ship upstream default config into package drv
- Manage configs with `services.intel-lpmd.configFiles`. No config generation for now.
- `configFiles` is an attribute of path. Where name is the name of each config file, value is the path to default config in the package.
- User can override the path value to override config, or set it to null to manage mutably.
