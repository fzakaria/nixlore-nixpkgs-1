From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.3 -> 2.26.0
Date: Thu, 03 Oct 2024 21:01:45 +0000
Message-ID: <345638.c2392329573@nixpkgs.nixlore.dev>
In-Reply-To: <345638@nixpkgs.nixlore.dev>
References: <345638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345638#issuecomment-2392329573
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test (with a warning that might need investigating):

```
Native library load failed.
java.lang.UnsatisfiedLinkError: /nix/store/hlb9wys01pr51x004mh8pk95z9y4q6m6-gdal-3.9.2/lib/jni/libgdalalljni.so: /nix/store/hfb55givv2afsz93b705hkjd9y98wqam-libspatialite-5.1.0/lib/libspatialite.so.8: undefined symbol: xmlNanoHTTPCleanup, version LIBXML2_2.4.30
Oct 03, 2024 8:56:33 PM it.geosolutions.imageio.gdalframework.GDALUtilities loadGDAL
WARNING: Failed to load the GDAL native libs. This is not a problem unless you need to use the GDAL plugins: they won't be enabled.
java.lang.UnsatisfiedLinkError: 'void org.gdal.gdal.gdalJNI.AllRegister()'
Oct 03, 2024 8:56:33 PM it.geosolutions.imageio.plugins.turbojpeg.TurboJpegUtilities load
INFO: TurboJPEG library loaded (turbojpeg)
20:56:33 WARN   [geoserver.logging] - Could not find GeoServer logging.xml (or old services.xml) settings for logging
2
```
