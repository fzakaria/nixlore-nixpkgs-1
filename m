From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Thu, 10 Oct 2024 21:29:22 +0000
Message-ID: <347724.rc1796120498@nixpkgs.nixlore.dev>
In-Reply-To: <347724.patch.1f09ed79a4fe@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev> <347724.patch.1f09ed79a4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#discussion_r1796120498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialite/xmlNanoHTTPCleanup.patch b/pkgs/development/libraries/libspatialite/xmlNanoHTTPCleanup.patch

Looking at the source, apparently the WFS is relying on libxml2 for fetching WFS over HTTP:

https://github.com/Dushistov/libspatialite/blob/156e902140c96dbcdc87409ac5824b1e6575ad84/src/wfs/wfs_in.c#L1294

Actually, all loading XML from web will be broken:

https://github.com/Dushistov/libspatialite/blob/156e902140c96dbcdc87409ac5824b1e6575ad84/src/gaiageo/gg_xml.c#L2891

I guess the project could use `xmlSetExternalEntityLoader` to specify custom fetcher (e.g. using curl) but that would not be trivial.

Also relevant https://www.gaia-gis.it/fossil/libspatialite/tktview?name=2b1697e601
