From: "Ilya-JBR" <Ilya-JBR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Virtualbox: rtldrNativeLoad: dlopen('libGL.so.1', RTLD_NOW | RTLD_LOCAL) failed: libGL.so.1: cannot open shared object file: No such file or directory
Date: Sat, 31 May 2025 12:30:16 +0000
Message-ID: <412657.c2925132193@nixpkgs.nixlore.dev>
In-Reply-To: <412657@nixpkgs.nixlore.dev>
References: <412657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412657#issuecomment-2925132193
X-GitHub-Login: Ilya-JBR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching the logs is a pain so here is the part that i think it's the most relevant 

```
00:00:01.302538 ******************* End of VT-x features ********************
00:00:01.302625 VMEmt: Halt method global1 (5)
00:00:01.302683 VMEmt: HaltedGlobal1 config: cNsSpinBlockThresholdCfg=2000
00:00:01.302711 Changing the VM state from 'CREATING' to 'CREATED'
00:00:01.304606 NAT: DNS settings changed, triggering update
00:00:01.304915 Changing the VM state from 'CREATED' to 'POWERING_ON'
00:00:01.305020 rtldrNativeLoad: dlopen('libGL.so.1', RTLD_NOW | RTLD_LOCAL) failed: libGL.so.1: cannot open shared object file: No such file or directory
00:00:01.305026 VMSVGA3d: failed to load libGL.so.1: VERR_FILE_NOT_FOUND
00:00:01.305030 AssertLogRel /build/VirtualBox-7.1.8/src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp(328) int glLdrInit(PPDMDEVINS): pfnRet
00:00:01.305031 glXGetFBConfigAttrib missing
00:00:01.305034 VMSetError: /build/VirtualBox-7.1.8/src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp(328) int glLdrInit(PPDMDEVINS); rc=VERR_VGA_GL_SYMBOL_NOT_FOUND
00:00:01.305035 VMSetError: Missing OpenGL symbol 'glXGetFBConfigAttrib'
00:00:01.305036 
00:00:01.305040 VMSVGA3d: Error loading OpenGL library and resolving necessary functions: VERR_VGA_GL_SYMBOL_NOT_FOUND
00:00:01.305043 VMSVGA3d: 3D support disabled! (vmsvga3dInit -> VERR_VGA_GL_SYMBOL_NOT_FOUND)
00:00:01.305289 AIOMgr: Endpoints without assigned bandwidth groups:
00:00:01.305295 AIOMgr:     /nix/store/v43im7fxxkdzby3axqpn9dbxabb06f90-virtualbox-7.1.8/share/virtualbox/VBoxGuestAdditions.iso
00:00:01.305297 AIOMgr:     /home/allen/Main/Virtualization/windows/windows.vdi
00:00:01.305393 Changing the VM state from 'POWERING_ON' to 'RUNNING'
00:00:01.305398 Console: Machine state changed to 'Running'
00:00:01.306096 EFI: debug point SEC_PREMEM
00:00:01.322779 GUI: UIMachineViewNormal::resendSizeHint: Restoring guest size-hint for screen 0 to 1918x996
00:00:01.325308 GUI: UIMachineLogicNormal::sltCheckForRequestedVisualStateType: Requested-state=1, Machine-state=6
00:00:01.409495 EFI: VBoxDbg> loadimage64 'SecMain.efi' 0xfffcc094 LB 0x0
00:00:01.409930 EFI: VBoxDbg> loadimage64 'PeiCore.efi' 0x2020120 LB 0x0
00:00:01.410375 EFI: VBoxDbg> loadimage64 'PcdPeim.efi' 0x2026fe0 LB 0x2720
00:00:01.411005 EFI: VBoxDbg> loadimage64 'ReportStatusCodeRouterPei.efi' 0x20297a0 LB 0xa00
00:00:01.411658 EFI: VBoxDbg> loadimage64 'StatusCodeHandlerPei.efi' 0x202a220 LB 0x7e0
00:00:01.412233 EFI: VBoxDbg> loadimage64 'PlatformPei.efi' 0x202aaa0 LB 0xfa60
00:00:01.416832 EFI: debug point SEC_POSTMEM
```
