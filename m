From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Thu, 13 Mar 2025 14:00:25 +0000
Message-ID: <385329.c2721369402@nixpkgs.nixlore.dev>
In-Reply-To: <385329@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#issuecomment-2721369402
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I succeeded to build and run Orthanc by disabling the line containing `GOOGLE_PROTOBUF_VERIFY_VERSION;`. I wish I could find the proper way to make it work.

```
❯ ./result/bin/Orthanc
W0313 14:59:51.113808             MAIN main.cpp:2102] Orthanc version: 1.12.6
W0313 14:59:51.113951             MAIN OrthancConfiguration.cpp:157] Using the default Orthanc configuration
W0313 14:59:51.127821             MAIN FromDcmtkBridge.cpp:383] Loading external DICOM dictionary: "/nix/store/k01fyygqcdzhq5l0hcirmzr1sqqs6zy1-dcmtk-3.6.9/share/dcmtk-3.6.9/dicom.dic"
W0313 14:59:51.134474             MAIN FromDcmtkBridge.cpp:383] Loading external DICOM dictionary: "/nix/store/k01fyygqcdzhq5l0hcirmzr1sqqs6zy1-dcmtk-3.6.9/share/dcmtk-3.6.9/private.dic"
W0313 14:59:51.144621             MAIN OrthancInitialization.cpp:437] SQLite index directory: "/home/pol/Code/NixOS/nixpkgs/OrthancStorage"
W0313 14:59:51.147495             MAIN OrthancInitialization.cpp:536] Storage directory: "/home/pol/Code/NixOS/nixpkgs/OrthancStorage"
W0313 14:59:51.153614             MAIN HttpClient.cpp:1201] No certificates are provided to validate peers.  Orthanc will use the native CA store. Set "HttpsCACertificates" if you need to do HTTPS requests and use custom CAs.
W0313 14:59:51.154768             MAIN LuaContext.cpp:95] Lua says: Lua toolbox installed
W0313 14:59:51.154993             MAIN LuaContext.cpp:95] Lua says: Lua toolbox installed
W0313 14:59:51.155388             MAIN ServerContext.cpp:592] Disk compression is disabled
W0313 14:59:51.155435             MAIN ServerIndex.cpp:395] No limit on the number of stored patients
W0313 14:59:51.155442             MAIN ServerIndex.cpp:415] No limit on the size of the storage area
W0313 14:59:51.155807             MAIN JobsEngine.cpp:276] The jobs engine has started with 2 threads
W0313 14:59:51.156010             MAIN main.cpp:1346] DICOM server listening with AET ORTHANC on port: 4242
W0313 14:59:51.156027             MAIN HttpServer.cpp:2046] HTTP compression is disabled
W0313 14:59:51.156035             MAIN main.cpp:1195] Remote LUA script execution is disabled
W0313 14:59:51.156041             MAIN main.cpp:1207] REST API cannot write to the file system because the "RestApiWriteToFileSystemEnabled" configuration is set to false.  The URI /instances/../export is disabled.  This is the most secure configuration.
W0313 14:59:51.156868             MAIN HttpServer.cpp:1804] HTTP server listening on port: 8042 (HTTPS encryption is disabled, remote access is not allowed)
W0313 14:59:51.156885             MAIN main.cpp:946] Orthanc has started
```
