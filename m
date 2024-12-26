From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Thu, 26 Dec 2024 16:38:17 +0000
Message-ID: <332296.r2523338288@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#pullrequestreview-2523338288
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How many of those patches have been upstreamed? The "don't install systemd units" patch can be easily modified to look at a variable:

```
if (SYSTEMD_FOUND AND (NOT DEFINED INSTALL_SYSTEMD_UNIT OR INSTALL_SYSTEMD_UNIT))
    pkg_get_variable(OTBR_SYSTEMD_UNIT_DIR systemd systemdsystemunitdir)
endif()
```

and then `lib.cmakeBool "INSTALL_SYSTEMD_UNIT" false` could be added to `cmakeFlags`

The static libs patch can instead be changed to:

```
if (NOT DEFINED Boost_USE_STATIC_LIBS)
    set(Boost_USE_STATIC_LIBS ON)
endif()
```

and then `lib.cmakeBool "Boost_USE_STATIC_LIBS" stdenv.targetPlatform.isStatic` could be added to `cmakeFlags`.

I'm not sure if the firewall script or the home assistant patch could be upstreamed, but any progress in that direction would be useful.
