From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Wed, 13 Mar 2024 15:59:32 +0000
Message-ID: <295344.c1994781860@nixpkgs.nixlore.dev>
In-Reply-To: <295344@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#issuecomment-1994781860
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The resulting binary does not appear to work in WINE:
> Log
> 
> ```
> 002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
> 002c:fixme:winediag:loader_init wine-staging 9.4 is a testing version containing experimental patches.
> 002c:fixme:winediag:loader_init Please mention your exact version when filing bug reports on winehq.org.
> 004c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
> 0054:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
> 004c:err:ole:StdMarshalImpl_MarshalInterface Failed to create ifstub, hr 0x80004002
> 004c:err:ole:CoMarshalInterface Failed to marshal the interface {6d5140c1-7436-11ce-8034-00aa006009fa}, hr 0x80004002
> 004c:err:ole:apartment_get_local_server_stream Failed: 0x80004002
> 004c:err:ole:start_rpcss Failed to open RpcSs service
> 0054:err:ole:StdMarshalImpl_MarshalInterface Failed to create ifstub, hr 0x80004002
> 0054:err:ole:CoMarshalInterface Failed to marshal the interface {6d5140c1-7436-11ce-8034-00aa006009fa}, hr 0x80004002
> 0054:err:ole:apartment_get_local_server_stream Failed: 0x80004002
> 007c:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\win32k.sys"
> 007c:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgkrnl.sys"
> 007c:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgmms1.sys"
> 00e4:fixme:msg:pack_message msg 14 (WM_ERASEBKGND) not supported yet
> wine: configuration in L"/tmp/wine" has been updated.
> 0134:fixme:wineusb:add_usb_device Interface 2 has 2 alternate settings; using the first one.
> 0134:fixme:wineusb:add_usb_device Interface 0 has 2 alternate settings; using the first one.
> 0134:fixme:wineusb:add_usb_device Interface 0 has 2 alternate settings; using the first one.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 0024:err:module:import_dll Library libglib-2.0-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libharfbuzz-0.dll") not found
> 0024:err:module:import_dll Library libharfbuzz-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avfilter-9.dll") not found
> 010c:fixme:wineusb:query_id Unhandled ID query type 0x5.
> 0024:err:module:import_dll Library libexpat-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libfontconfig-1.dll") not found
> 0024:err:module:import_dll Library libfontconfig-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avfilter-9.dll") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libssh.dll") not found
> 0024:err:module:import_dll Library libssh.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libwinpthread-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libsrt.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libp11-kit-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libidn2-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libunistring-5.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libtasn1-6.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libintl-8.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libgnutls-30.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library avformat-60.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avfilter-9.dll") not found
> 0024:err:module:import_dll Library avfilter-9.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avdevice-60.dll") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libssh.dll") not found
> 0024:err:module:import_dll Library libssh.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libwinpthread-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libsrt.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libp11-kit-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libidn2-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libunistring-5.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libtasn1-6.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libintl-8.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libgnutls-30.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library avformat-60.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avdevice-60.dll") not found
> 0024:err:module:import_dll Library avdevice-60.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\ffmpeg.exe") not found
> 0024:err:module:import_dll Library libglib-2.0-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libharfbuzz-0.dll") not found
> 0024:err:module:import_dll Library libharfbuzz-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avfilter-9.dll") not found
> 0024:err:module:import_dll Library libexpat-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libfontconfig-1.dll") not found
> 0024:err:module:import_dll Library libfontconfig-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avfilter-9.dll") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libssh.dll") not found
> 0024:err:module:import_dll Library libssh.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libwinpthread-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libsrt.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libp11-kit-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libidn2-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libunistring-5.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libtasn1-6.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libintl-8.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libgnutls-30.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library avformat-60.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avfilter-9.dll") not found
> 0024:err:module:import_dll Library avfilter-9.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\ffmpeg.exe") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libssh.dll") not found
> 0024:err:module:import_dll Library libssh.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libwinpthread-1.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libcrypto-3.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libsrt.dll") not found
> 0024:err:module:import_dll Library libsrt.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library libp11-kit-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libidn2-0.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libunistring-5.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libtasn1-6.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libintl-8.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\libgnutls-30.dll") not found
> 0024:err:module:import_dll Library libgnutls-30.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\avformat-60.dll") not found
> 0024:err:module:import_dll Library avformat-60.dll (which is needed by L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\ffmpeg.exe") not found
> 0024:err:module:loader_init Importing dlls for L"Z:\\Users\\atemu\\Projects\\nixpkgs\\result-bin\\bin\\ffmpeg.exe" failed, status c0000135
> ```
> 
> Did you test this on actual Windows?

You can't just run wine directly, I needed to create an installer. When I created the installer, I needed to manually copy dll's, (no sym links) to the same location where the exe existed. I have run a qtmultimedia example application which has ffmpeg as a dependency. I ran this on actual windows.
