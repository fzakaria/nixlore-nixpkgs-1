From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Mon, 09 Dec 2024 16:42:38 +0000
Message-ID: <362294.c2528655203@nixpkgs.nixlore.dev>
In-Reply-To: <362294@nixpkgs.nixlore.dev>
References: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294#issuecomment-2528655203
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> VMWare support told me to add the following to my VM's vmx file which fixed a number of graphical issues:
> 
> ```ini
> mks.enableDX12Renderer = "FALSE"
> mks.enableGLRenderer = "TRUE"
> ```
> 
> I'm not sure if that will fix the crash or not but it's worth a shot.

It seems GLX is now happy!
```
Dec 09 10:31:23 nixos /nix/store/xr6cl3jy97mdaq7bc9mw4s3s1l51wa2v-gdm-47.0/libexec/gdm-x-session[2205]: (II) Initializing extension GLX
Dec 09 10:31:23 nixos /nix/store/xr6cl3jy97mdaq7bc9mw4s3s1l51wa2v-gdm-47.0/libexec/gdm-x-session[2205]: (II) AIGLX: Screen 0 is not DRI2 capable
Dec 09 10:31:23 nixos /nix/store/xr6cl3jy97mdaq7bc9mw4s3s1l51wa2v-gdm-47.0/libexec/gdm-x-session[2205]: (II) IGLX: Loaded and initialized swrast
Dec 09 10:31:23 nixos /nix/store/xr6cl3jy97mdaq7bc9mw4s3s1l51wa2v-gdm-47.0/libexec/gdm-x-session[2205]: (II) GLX: Initialized DRISWRAST GL provider for screen 0
```

But it looks like changes to the VM options in the Virtual Machine Settings window recreate the vmx file without preserving the change. Is there any way to make the two lines permanent? 

I found this https://knowledge.broadcom.com/external/article/311480/editing-the-vmx-file-of-a-vmware-worksta.html but it doesn't really tell if the customized lines are preserved if I change anything unrelated to the 3d acceleration.
