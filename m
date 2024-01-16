From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Tue, 16 Jan 2024 11:24:21 +0000
Message-ID: <280279.c1893551658@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1893551658
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this doesn't build on darwin. From the ofBorg [log](https://github.com/NixOS/nixpkgs/pull/280279/checks?check_run_id=20428125810):


```
       > Center      (  400.0,  300.0)
       > Band 1 Block=800x5 Type=UInt16, ColorInterp=Gray
       >   NoData Value=255
       > Native library load failed.
       > java.lang.UnsatisfiedLinkError: no gdalalljni in java.library.path: /nix/store/iyysy6nv6w55cy2lkignza88hdascpa9-gdal-3.8.2/lib/
       > Exception in thread "main" java.lang.UnsatisfiedLinkError: 'void org.gdal.gdal.gdalJNI.AllRegister()'
       >    at org.gdal.gdal.gdalJNI.AllRegister(Native Method)
       >    at org.gdal.gdal.gdal.AllRegister(gdal.java:712)
       >       at Main.main(main.java:4)
       For full logs, run 'nix log /nix/store/43ryfz175vlkmg60i43h79nraifkxml6-gdal-tests.drv'.
```

Seems like ti `.so` file could not be built.

There are several `errors` in the [full log](https://logs.ofborg.org/?key=nixos/nixpkgs.280279&attempt_id=3729e557-563b-4c57-903c-4cdd7329c7b9), like:

```
/tmp/nix-build-gdal-3.8.2.drv-1/source/build/swig/java/org_patched/org/gdal/ogr/ogr.java:17: error: invalid uri: "#Open(java.lang.String, int)"
OR
/tmp/nix-build-gdal-3.8.2.drv-1/source/build/swig/java/org_patched/org/gdal/gdal/Band.java:514: error: invalid uri: "#ReadBlock_Direct(int, int, java.nio.ByteBuffer)"
```

I have no way to inspect this on a Mac.
