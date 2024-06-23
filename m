From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant-custom-components.spook: init at 3.0.1
Date: Sun, 23 Jun 2024 19:45:08 +0000
Message-ID: <322011.c2185285414@nixpkgs.nixlore.dev>
In-Reply-To: <322011@nixpkgs.nixlore.dev>
References: <322011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322011#issuecomment-2185285414
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the repo contains two components, can we expose them as two dedicated component packages, sharing the same src?

@mweinelt They aren't supposed to be installed separately, in HACS there's just a single Spook package. `spook_inverse` is [a helper](https://spook.boo/inverse) that's meant to be a part of `spook`. The separate manifest.json is just a hack that makes it possible to provide a helper – it wouldn't be possible otherwise, as the `integration_type: "hub"` in the core manifest does not let the component provide helpers.

It's just kind of messy. The HACS version does this weird thing where it symlinks `spook_inverse` to `custom_components` then restarts hass, which I patched out here. Separating it into two packages is not the intended use, but it's technically possible as the child component doesn't really depend on any code from the parent. Should I try to do that or keep it reasonably close to upstream?
