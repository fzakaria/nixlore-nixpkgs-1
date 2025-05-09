From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 05:49:01 +0000
Message-ID: <386857.c2865203337@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2865203337
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added win64 to the path to hopefully get it to detect wine
> 
> ```nix
> makeWrapper ${lib.getExe electron} $out/bin/bs-manager \
>       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
>       --add-flags $out/share/bs-manager/resources/app.asar \
>       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
>       --inherit-argv0 \
>       --set PATH "${lib.makeBinPath [ wine64 ]}/wine64":$PATH
> ```

@Mistyttm I don't believe using system wine is appropriate here, since it may mismatch the proton version and cause errors with mismatched prefix version. When I patch bs-manager to launch wine correctly it fails because of the prefix version:
```
00:47:06.188 › Linux spawn command
> "wine64" "/home/sapphire/BSManager/BSInstances/1.39.1/IPA.exe" "/home/sapphire/BSManager/BSInstances/1.39.1/Beat Saber.exe" -n
00:47:06.342 › IPA process stderr wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 0040), starting debugger...
00:47:06.567 › IPA process stderr wine: Unhandled page fault on write access to 000000014001FB38 at address 00006FFFFFF55318 (thread 0058), starting debugger...
00:47:16.330 › IPA process stderr 0034:err:service:process_send_start_message service L"Winedevice1" failed to start
00:47:16.331 › IPA process stderr 0034:fixme:service:scmdatabase_autostart_services Auto-start service L"MountMgr" failed to start: 1053
00:47:16.354 › IPA process stderr wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 0078), starting debugger...
00:47:26.342 › IPA process stderr 0034:err:service:process_send_start_message service L"Winedevice2" failed to start
00:47:26.342 › IPA process stderr 0034:fixme:service:scmdatabase_autostart_services Auto-start service L"SharedGpuResources" failed to start: 1053
00:47:26.400 › IPA process stderr wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 0090), starting debugger...
00:47:26.533 › IPA process stderr 00a0:err:seh:user_callback_handler ignoring exception c0000005
00:47:26.535 › IPA process stderr 00a0:err:seh:user_callback_handler ignoring exception c0000005
00:47:26.536 › IPA process stderr 00a0:err:seh:user_callback_handler ignoring exception c0000005
00:47:26.537 › IPA process stderr 00a0:err:seh:user_callback_handler ignoring exception c0000005
00:47:26.571 › IPA process stderr 0098:fixme:dbghelp:elf_search_auxv can't find symbol in module
00:47:26.585 › IPA process stderr 0098:fixme:dbghelp:elf_search_auxv can't find symbol in module
00:47:26.640 › IPA process stderr 0034:err:service:process_send_start_message service L"PlugPlay" failed to start
00:47:26.640 › IPA process stderr 0034:fixme:service:scmdatabase_autostart_services Auto-start service L"PlugPlay" failed to start: 1053
00:47:26.663 › IPA process stderr wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 00ac), starting debugger...
00:47:36.206 › Ipa process timeout
00:47:36.206 › Error: BSIPA failed to install
    at /nix/store/blxdkh49lsb40xml653lk4yc6nxgzyhs-bs-manager-1.5.3/share/bs-manager/resources/app.asar/dist/main/main.js:14:1218146
    at processTicksAndRejections (node:internal/process/task_queues:95:5) cannot-install-bsipa null
00:47:36.652 › IPA process stderr 0034:err:service:process_send_start_message service L"Eventlog" failed to start
```
