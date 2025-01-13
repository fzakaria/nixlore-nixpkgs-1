From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Mon, 13 Jan 2025 14:56:22 +0000
Message-ID: <367496.c2587329252@nixpkgs.nixlore.dev>
In-Reply-To: <367496@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#issuecomment-2587329252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add doas support. I've implemented this [here](https://github.com/erikarvstedt/nixpkgs/commits/paperless-manage-doas/), feel free to squash.

regarding ```The `paperless` module requires `sudo` or `doas` to be enabled```: that is not true, you just then need to figure out how to run the script as the paperless user on your own which IMO is a fine solution and puts people not using the standard sudo back to where we are right now but with a hard error.

Also having a throw in the module system is forbidden as that halts the entire evaluation on the first error. It must be an assertion.
