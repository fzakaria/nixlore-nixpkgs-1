From: "nwellnhof" <nwellnhof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Sun, 13 Oct 2024 11:34:07 +0000
Message-ID: <347724.c2408942467@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2408942467
X-GitHub-Login: nwellnhof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit(jtojnar): It has been approved: https://groups.google.com/g/spatialite-users/c/FLBqJNIDkNQ

The comment by Sandro is mostly wrong. This has nothing to do with memory leaks. The call to `xmlNanoHTTPCleanup` is only required to pick up a changes to the HTTP_PROXY environment variable in long-running processes.

> Anything I could try to test this?

You could try to use the `.loadwfs` command of the [spatiallite CLI](https://www.gaia-gis.it/fossil/libspatialite/wiki?name=dot+macros). This requires a WFS data source on an HTTP server. Note that HTTPS never was and never will be supported.
