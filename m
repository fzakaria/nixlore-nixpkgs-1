From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Tue, 15 Jul 2025 15:38:38 +0000
Message-ID: <382309.c3074186808@nixpkgs.nixlore.dev>
In-Reply-To: <382309@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309#issuecomment-3074186808
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created an nixos integration test to show how the module can be integrated into the netbox nix module.

When DATABASES is just being added to the extraConfig as described in the README of netbox-branching, the following error prevents netbox from starting.

> django.core.exceptions.ImproperlyConfigured: DATABASE and DATABASES may not be set together. The use of DATABASES is encouraged.

This is becuase the netbox module configures a DATABASE by default (local postgres instance), which is being added to the final configuration.py in the netbox module. The extraConfig is being appended to this file, so we should be able to `del DATABASE` in the extraConfig, to remove this code. This again, leads to another issue:

> django.core.exceptions.ImproperlyConfigured: No default database has been configured.

Any ideas?

We could rename the `DATABASE` option in the module to `DATABASES.default`, which is the new django structure (see netbox configuration_example.py) and add a deprecation warning for `DATABASE`. This fixes the issue with invalid DATABASE configuration, but the error still occurs.
